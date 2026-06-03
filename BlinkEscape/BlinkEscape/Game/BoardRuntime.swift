import Foundation

// MARK: - BoardRuntime
// Owns the live tile grid and all mutation logic.
// Does NOT know about rendering — emits events via closure.

final class BoardRuntime {
    let blueprint: StageBlueprint
    private(set) var grid: [[TileState]]
    private(set) var playerPos: TilePos
    private(set) var worldTime: Double = 0   // accumulated world-time seconds
    private(set) var isBlinking = false
    private var spawnPos: TilePos = TilePos(col: 1, row: 1)

    // Current occupied cell of each moving block (index matches blueprint.moverTracks)
    private(set) var moverCells: [TilePos] = []

    var onMutation: (([TilePos]) -> Void)?   // changed positions
    var onPlayerMoved: ((TilePos, TilePos) -> Void)?  // from, to
    var onCollected: ((TilePos) -> Void)?
    var onExitReached: (() -> Void)?
    var onDeath: (() -> Void)?
    var onMoverMoved: ((Int, TilePos) -> Void)?  // mover index, new cell

    init(blueprint: StageBlueprint) {
        self.blueprint = blueprint
        // Build initial grid
        var g = [[TileState]]()
        for r in 0..<blueprint.rows {
            var row = [TileState]()
            for c in 0..<blueprint.cols {
                let kind = blueprint.tiles[r][c]
                row.append(TileState(
                    kind: kind,
                    isPassable: kind == .empty || kind == .collectible || kind == .exit || kind == .player || kind == .teleport || kind == .moverTrack,
                    phase: .both,
                    laserActive: blueprint.laserRows.contains(r) && kind == .laser,
                    doorOpen: false,
                    collected: false
                ))
            }
            g.append(row)
        }
        self.grid = g
        // Find player start
        var start = TilePos(col: 1, row: 1)
        outer: for r in 0..<blueprint.rows {
            for c in 0..<blueprint.cols {
                if blueprint.tiles[r][c] == .player {
                    start = TilePos(col: c, row: r)
                    break outer
                }
            }
        }
        // Default: player starts at (1,1) if no explicit player tile
        self.playerPos = start
        self.spawnPos = start
        // Seed moving blocks at their world-time-zero cell and block those cells.
        self.moverCells = blueprint.moverTracks.map { $0.cell(at: 0) }
        applyRealityState()
        applyMoverOccupancy(previous: [])
    }

    // MARK: - Blink lifecycle

    func beginBlink() {
        guard !isBlinking else { return }
        isBlinking = true
        applyBlinkState()
    }

    func endBlink(duration: Double) {
        guard isBlinking else { return }
        isBlinking = false
        worldTime += duration * 10  // 1 real second = 10 world seconds
        applyRealityState()
        updateTimeDoors()
        updateLasers()
        updateMovers()
        checkTeleport()
        // After the world re-settles, a pulsing laser or an arriving block
        // may now occupy the player's cell — that is a lethal misjudgement.
        resolveStandingHazards()
    }

    // Return the player to the start and rewind the world to time zero so the
    // board is back in its initial, observable state after a fatal misjudgement.
    func respawn() {
        let from = playerPos
        playerPos = spawnPos
        worldTime = 0
        isBlinking = false
        applyRealityState()
        updateTimeDoors()
        updateLasers()
        updateMovers()
        if from != playerPos { onPlayerMoved?(from, playerPos) }
    }

    // MARK: - Player movement

    func movePlayer(to dest: TilePos) {
        guard canMove(to: dest) else { return }
        let from = playerPos
        let kind = grid[dest.row][dest.col].kind

        if kind == .collectible && !grid[dest.row][dest.col].collected {
            grid[dest.row][dest.col].collected = true
            grid[dest.row][dest.col].kind = .empty
            grid[dest.row][dest.col].isPassable = true
            onCollected?(dest)
        }

        playerPos = dest
        onPlayerMoved?(from, dest)

        // Check laser death before exit check
        if !isBlinking && grid[dest.row][dest.col].laserActive {
            onDeath?()
            return
        }

        if kind == .exit {
            onExitReached?()
        }
    }

    func canMove(to pos: TilePos) -> Bool {
        guard pos.col >= 0, pos.row >= 0,
              pos.col < blueprint.cols, pos.row < blueprint.rows
        else { return false }
        let t = grid[pos.row][pos.col]
        if !t.isPassable { return false }
        if t.kind == .timeDoor && !t.doorOpen { return false }
        if t.laserActive && !isBlinking { return false }
        return true
    }

    // MARK: - State transitions

    private func applyRealityState() {
        var changed = [TilePos]()
        for r in 0..<blueprint.rows {
            for c in 0..<blueprint.cols {
                let kind = blueprint.tiles[r][c]
                var t = grid[r][c]
                switch kind {
                case .phaseWall:
                    t.isPassable = false
                    t.kind = .phaseWall
                case .ghostBridge:
                    t.isPassable = false
                    t.kind = .ghostBridge
                case .laser:
                    // Steady lasers are on in reality. Pulsing lasers are
                    // governed by updateLasers() based on world-time phase.
                    if blueprint.laserPeriod <= 0 {
                        t.laserActive = true
                    }
                default: break
                }
                if t.isPassable != grid[r][c].isPassable || t.laserActive != grid[r][c].laserActive {
                    changed.append(TilePos(col: c, row: r))
                }
                grid[r][c] = t
            }
        }
        if !changed.isEmpty { onMutation?(changed) }
    }

    private func applyBlinkState() {
        var changed = [TilePos]()
        for r in 0..<blueprint.rows {
            for c in 0..<blueprint.cols {
                let kind = blueprint.tiles[r][c]
                var t = grid[r][c]
                switch kind {
                case .phaseWall:
                    t.isPassable = true
                    t.kind = .phaseWall
                case .ghostBridge:
                    t.isPassable = true
                    t.kind = .ghostBridge
                case .laser:
                    t.laserActive = false
                default: break
                }
                if t.isPassable != grid[r][c].isPassable || t.laserActive != grid[r][c].laserActive {
                    changed.append(TilePos(col: c, row: r))
                }
                grid[r][c] = t
            }
        }
        if !changed.isEmpty { onMutation?(changed) }
    }

    private func updateTimeDoors() {
        guard blueprint.timeDoorPeriod > 0 else { return }
        let phase = Int(worldTime / blueprint.timeDoorPeriod) % 2
        let open = phase == 1
        var changed = [TilePos]()
        for r in 0..<blueprint.rows {
            for c in 0..<blueprint.cols {
                if blueprint.tiles[r][c] == .timeDoor {
                    let wasOpen = grid[r][c].doorOpen
                    grid[r][c].doorOpen = open
                    grid[r][c].isPassable = open
                    if wasOpen != open { changed.append(TilePos(col: c, row: r)) }
                }
            }
        }
        if !changed.isEmpty { onMutation?(changed) }
    }

    // MARK: Pulsing lasers
    // Lasers blink on/off on a world-time cycle. The duration the player
    // holds a blink decides which half of the cycle they reopen their eyes in.
    private func updateLasers() {
        guard blueprint.laserPeriod > 0 else { return }
        let on = Int(worldTime / blueprint.laserPeriod) % 2 == 0
        var changed = [TilePos]()
        for r in blueprint.laserRows {
            for c in 0..<blueprint.cols where grid[r][c].kind == .laser {
                if grid[r][c].laserActive != on {
                    grid[r][c].laserActive = on
                    changed.append(TilePos(col: c, row: r))
                }
            }
        }
        if !changed.isEmpty { onMutation?(changed) }
    }

    // MARK: Moving blocks
    // Each block advances along its track based on world-time, then re-blocks
    // its new cell and frees its old one. Movers only progress across a blink,
    // never in reality, so the board is readable while the eyes are open.
    private func updateMovers() {
        guard !blueprint.moverTracks.isEmpty else { return }
        let previous = moverCells
        moverCells = blueprint.moverTracks.map { $0.cell(at: worldTime) }
        applyMoverOccupancy(previous: previous)
    }

    private func applyMoverOccupancy(previous: [TilePos]) {
        // Free cells the blocks just left (unless another block still sits there),
        // restoring each tile's own natural passability.
        for old in previous where !moverCells.contains(old) {
            grid[old.row][old.col].isPassable = naturalPassable(blueprint.tiles[old.row][old.col])
        }
        // Occupy current cells.
        for cell in moverCells {
            grid[cell.row][cell.col].isPassable = false
        }
        for (i, cell) in moverCells.enumerated() {
            if i >= previous.count || previous[i] != cell {
                onMoverMoved?(i, cell)
            }
        }
    }

    // Whether a tile of this kind lets the player stand on it when no block
    // or active hazard is present.
    private func naturalPassable(_ kind: TileKind) -> Bool {
        switch kind {
        case .empty, .collectible, .exit, .player, .teleport, .moverTrack:
            return true
        default:
            return false
        }
    }

    // MARK: Standing-hazard resolution
    // Called after the world re-settles post-blink: if the player is now
    // sharing a cell with an active laser or a moving block, they die.
    private func resolveStandingHazards() {
        let here = grid[playerPos.row][playerPos.col]
        if here.laserActive {
            onDeath?()
            return
        }
        if moverCells.contains(playerPos) {
            onDeath?()
            return
        }
    }

    private func checkTeleport() {
        for pair in blueprint.teleportPairs {
            if playerPos == pair.0 {
                let dest = pair.1
                if canMove(to: dest) {
                    let from = playerPos
                    playerPos = dest
                    onPlayerMoved?(from, dest)
                }
            } else if playerPos == pair.1 {
                let dest = pair.0
                if canMove(to: dest) {
                    let from = playerPos
                    playerPos = dest
                    onPlayerMoved?(from, dest)
                }
            }
        }
    }

    // MARK: - Queries

    func tile(at pos: TilePos) -> TileState {
        grid[pos.row][pos.col]
    }

    func exitPos() -> TilePos? {
        for r in 0..<blueprint.rows {
            for c in 0..<blueprint.cols {
                if blueprint.tiles[r][c] == .exit { return TilePos(col: c, row: r) }
            }
        }
        return nil
    }

    func collectiblesRemaining() -> Int {
        var count = 0
        for r in 0..<blueprint.rows {
            for c in 0..<blueprint.cols {
                if grid[r][c].kind == .collectible && !grid[r][c].collected { count += 1 }
            }
        }
        return count
    }
}