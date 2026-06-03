import Foundation

// MARK: - Tile types

enum TileKind: Int, Codable {
    case empty = 0
    case wall
    case phaseWall      // exists in reality, vanishes on blink
    case ghostBridge    // appears on blink, vanishes in reality
    case laser          // horizontal laser beam row
    case timeDoor       // opens at specific world-time intervals
    case teleport       // spatial jump pair
    case player
    case exit
    case collectible
    case moverTrack     // groove a moving block travels along (passable when block is elsewhere)
}

struct TilePos: Hashable, Equatable {
    var col: Int
    var row: Int
}

// MARK: - Moving block (time elevator / sliding wall)
// A solid block that ping-pongs along `path`. It only advances while the
// player blinks (world-time leaps forward); in reality it is frozen so the
// player can observe and plan. You must blink the right amount of time to
// make it stop somewhere that clears your route — or crush you.
struct MoverTrack {
    let path: [TilePos]      // ordered cells the block can occupy
    let stepPeriod: Double   // world-seconds the block spends per cell

    // Current occupied cell for a given world-time, ping-ponging end to end.
    func cell(at worldTime: Double) -> TilePos {
        guard path.count > 1, stepPeriod > 0 else { return path.first ?? TilePos(col: 0, row: 0) }
        let step = Int(worldTime / stepPeriod)
        let span = 2 * (path.count - 1)            // full there-and-back cycle
        let phase = ((step % span) + span) % span
        let idx = phase < path.count ? phase : span - phase
        return path[idx]
    }
}

// MARK: - Difficulty

enum Difficulty: Int, Codable {
    case easy = 1, medium, hard, extreme

    var label: String {
        switch self {
        case .easy:    return "EASY"
        case .medium:  return "MED"
        case .hard:    return "HARD"
        case .extreme: return "EXT"
        }
    }
}

// MARK: - Stage definition

struct StageBlueprint {
    let id: Int
    let chapter: Int
    let cols: Int
    let rows: Int
    let blinkLimit: Int
    let tiles: [[TileKind]]         // [row][col]
    let timeDoorPeriod: Double      // seconds of world-time between open/close
    let teleportPairs: [(TilePos, TilePos)]
    let laserRows: [Int]            // rows that have lasers
    let collectibles: [TilePos]
    let title: String
    let difficulty: Difficulty

    // New time-driven mechanics. Default to inert so all existing stages
    // keep their original behavior without touching their call-sites.
    let laserPeriod: Double         // >0 = lasers pulse on/off every N world-seconds
    let moverTracks: [MoverTrack]   // moving blocks that advance only during blinks

    init(id: Int, chapter: Int, cols: Int, rows: Int, blinkLimit: Int,
         tiles: [[TileKind]], timeDoorPeriod: Double,
         teleportPairs: [(TilePos, TilePos)], laserRows: [Int],
         collectibles: [TilePos], title: String, difficulty: Difficulty,
         laserPeriod: Double = 0, moverTracks: [MoverTrack] = []) {
        self.id = id
        self.chapter = chapter
        self.cols = cols
        self.rows = rows
        self.blinkLimit = blinkLimit
        self.tiles = tiles
        self.timeDoorPeriod = timeDoorPeriod
        self.teleportPairs = teleportPairs
        self.laserRows = laserRows
        self.collectibles = collectibles
        self.title = title
        self.difficulty = difficulty
        self.laserPeriod = laserPeriod
        self.moverTracks = moverTracks
    }
}

// MARK: - Runtime tile state

struct TileState {
    var kind: TileKind
    var isPassable: Bool
    var phase: TilePhase
    var laserActive: Bool
    var doorOpen: Bool
    var collected: Bool
}

enum TilePhase {
    case reality, blinkWorld, both
}

// MARK: - Session record (persisted)

struct StageRecord: Codable {
    var stageId: Int
    var bestTime: Double
    var bestBlinks: Int
    var bestCollected: Int
    var grade: Grade
    var unlocked: Bool
    var completed: Bool
}

enum Grade: String, Codable, Comparable {
    case b = "B", a = "A", s = "S", ss = "SS", sss = "SSS"

    static func < (lhs: Grade, rhs: Grade) -> Bool {
        let order: [Grade] = [.b, .a, .s, .ss, .sss]
        return order.firstIndex(of: lhs)! < order.firstIndex(of: rhs)!
    }

    static func compute(time: Double, blinks: Int, blinkLimit: Int,
                        collected: Int, totalCollectibles: Int, errors: Int) -> Grade {
        var score = 0.0
        // time component (40%)
        let timeScore = max(0, 1.0 - time / 120.0)
        score += timeScore * 40
        // blink efficiency (30%)
        let blinkScore = blinkLimit > 0 ? max(0, 1.0 - Double(blinks) / Double(blinkLimit)) : 0.5
        score += blinkScore * 30
        // collectibles (20%)
        let colScore = totalCollectibles > 0 ? Double(collected) / Double(totalCollectibles) : 1.0
        score += colScore * 20
        // errors (10%)
        let errScore = max(0, 1.0 - Double(errors) * 0.2)
        score += errScore * 10

        switch score {
        case 95...: return .sss
        case 85...: return .ss
        case 70...: return .s
        case 55...: return .a
        default:    return .b
        }
    }
}