import SpriteKit

// MARK: - TileMutation
// Renders and animates individual tiles in the SpriteKit scene.
// Owns the visual node pool; BoardRuntime owns the data.

final class TileMutation {
    private weak var scene: SKScene?
    private var nodes: [[SKNode]] = []
    private var moverNodes: [SKNode] = []   // one block node per mover track
    private let tileSize: CGFloat
    private let origin: CGPoint  // bottom-left of grid in scene coords
    private let blueprint: StageBlueprint

    init(scene: SKScene, blueprint: StageBlueprint, tileSize: CGFloat, origin: CGPoint) {
        self.scene = scene
        self.blueprint = blueprint
        self.tileSize = tileSize
        self.origin = origin
        buildInitialGrid()
    }

    // MARK: - Build

    private func buildInitialGrid() {
        guard let scene else { return }
        let container = SKNode()
        container.name = "tileContainer"
        container.zPosition = 1
        scene.addChild(container)

        nodes = Array(repeating: Array(repeating: SKNode(), count: blueprint.cols), count: blueprint.rows)

        for r in 0..<blueprint.rows {
            for c in 0..<blueprint.cols {
                let kind = blueprint.tiles[r][c]
                let node = makeTileNode(kind: kind, col: c, row: r)
                container.addChild(node)
                nodes[r][c] = node
            }
        }

        buildMoverNodes(in: container)
    }

    private func buildMoverNodes(in container: SKNode) {
        moverNodes = []
        for track in blueprint.moverTracks {
            let start = track.cell(at: 0)
            let s = tileSize - 4
            let block = SKSpriteNode(color: Palette.skWall, size: CGSize(width: s, height: s))
            block.position = tileCenter(col: start.col, row: start.row)
            block.zPosition = 4
            // Distinguish a moving block from a static wall: hazard-tinted edge + core.
            let border = SKShapeNode(rectOf: CGSize(width: s - 2, height: s - 2), cornerRadius: 3)
            border.strokeColor = Palette.skDanger.withAlphaComponent(0.9)
            border.fillColor = .clear
            border.lineWidth = 2
            block.addChild(border)
            let core = SKShapeNode(rectOf: CGSize(width: s * 0.34, height: s * 0.34), cornerRadius: 2)
            core.fillColor = Palette.skDanger.withAlphaComponent(0.5)
            core.strokeColor = .clear
            block.addChild(core)
            let pulse = SKAction.sequence([
                SKAction.fadeAlpha(to: 0.45, duration: 0.5),
                SKAction.fadeAlpha(to: 0.9, duration: 0.5)
            ])
            core.run(SKAction.repeatForever(pulse))
            container.addChild(block)
            moverNodes.append(block)
        }
    }

    private func makeTileNode(kind: TileKind, col: Int, row: Int) -> SKNode {
        let pos = tileCenter(col: col, row: row)
        let s = tileSize - 2

        switch kind {
        case .wall:
            let n = SKSpriteNode(color: Palette.skWall, size: CGSize(width: s, height: s))
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            let border = SKShapeNode(rectOf: CGSize(width: s - 1, height: s - 1), cornerRadius: 2)
            border.strokeColor = Palette.skAccent.withAlphaComponent(0.22)
            border.fillColor = .clear
            border.lineWidth = 1
            n.addChild(border)
            return n

        case .phaseWall:
            let n = SKSpriteNode(color: Palette.skPhase, size: CGSize(width: s, height: s))
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            let border = SKShapeNode(rectOf: CGSize(width: s - 1, height: s - 1), cornerRadius: 2)
            border.strokeColor = Palette.skAccent.withAlphaComponent(0.85)
            border.fillColor = .clear
            border.lineWidth = 2
            n.addChild(border)
            let pulse = SKAction.sequence([
                SKAction.fadeAlpha(to: 0.55, duration: 0.7),
                SKAction.fadeAlpha(to: 1.0,  duration: 0.7)
            ])
            n.run(SKAction.repeatForever(pulse))
            return n

        case .ghostBridge:
            let n = SKSpriteNode(color: Palette.skBridge.withAlphaComponent(0.55),
                                 size: CGSize(width: s, height: s * 0.45))
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            n.alpha = 0.35
            return n

        case .laser:
            let n = SKNode()
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            let beam = SKSpriteNode(color: Palette.skLaser, size: CGSize(width: s, height: 4))
            beam.name = "laserBeam"
            n.addChild(beam)
            let glow = SKSpriteNode(color: Palette.skLaser.withAlphaComponent(0.45),
                                    size: CGSize(width: s, height: 14))
            n.addChild(glow)
            let flicker = SKAction.sequence([
                SKAction.fadeAlpha(to: 0.55, duration: 0.08),
                SKAction.fadeAlpha(to: 1.0,  duration: 0.08)
            ])
            beam.run(SKAction.repeatForever(flicker))
            return n

        case .timeDoor:
            let n = SKNode()
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            let door = SKShapeNode(rectOf: CGSize(width: s * 0.65, height: s), cornerRadius: 3)
            door.fillColor = Palette.skAccent.withAlphaComponent(0.25)
            door.strokeColor = Palette.skAccent
            door.lineWidth = 2.5
            door.name = "doorShape"
            n.addChild(door)
            return n

        case .teleport:
            let n = SKNode()
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            let ring = SKShapeNode(circleOfRadius: s * 0.36)
            ring.fillColor = Palette.skGhost.withAlphaComponent(0.3)
            ring.strokeColor = Palette.skGhost
            ring.lineWidth = 2.5
            n.addChild(ring)
            let spin = SKAction.rotate(byAngle: .pi * 2, duration: 2)
            ring.run(SKAction.repeatForever(spin))
            return n

        case .exit:
            let n = SKNode()
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            let outer = SKShapeNode(rectOf: CGSize(width: s, height: s), cornerRadius: 4)
            outer.fillColor = Palette.skExit.withAlphaComponent(0.25)
            outer.strokeColor = Palette.skExit
            outer.lineWidth = 2.5
            n.addChild(outer)
            let inner = SKShapeNode(rectOf: CGSize(width: s * 0.5, height: s * 0.5), cornerRadius: 2)
            inner.fillColor = Palette.skExit.withAlphaComponent(0.6)
            inner.strokeColor = .clear
            n.addChild(inner)
            let pulse = SKAction.sequence([
                SKAction.scale(to: 1.12, duration: 0.55),
                SKAction.scale(to: 0.92, duration: 0.55)
            ])
            outer.run(SKAction.repeatForever(pulse))
            return n

        case .collectible:
            let n = SKNode()
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            let gem = SKShapeNode(circleOfRadius: s * 0.22)
            gem.fillColor = Palette.skAccent
            gem.strokeColor = UIColor.white.withAlphaComponent(0.6)
            gem.lineWidth = 1.5
            n.addChild(gem)
            let bob = SKAction.sequence([
                SKAction.moveBy(x: 0, y: 5, duration: 0.45),
                SKAction.moveBy(x: 0, y: -5, duration: 0.45)
            ])
            gem.run(SKAction.repeatForever(bob))
            return n

        case .moverTrack:
            let n = SKNode()
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            // A recessed rail so the player can read where a block may slide.
            let groove = SKShapeNode(rectOf: CGSize(width: s * 0.82, height: s * 0.82), cornerRadius: 3)
            groove.fillColor = Palette.skWall.withAlphaComponent(0.18)
            groove.strokeColor = Palette.skDanger.withAlphaComponent(0.28)
            groove.lineWidth = 1
            n.addChild(groove)
            return n

        default:
            let n = SKNode()
            n.position = pos
            n.name = "tile_\(col)_\(row)"
            return n
        }
    }

    // MARK: - Mutations

    func applyMutation(at positions: [TilePos], board: BoardRuntime, isBlinking: Bool) {
        for pos in positions {
            let t = board.tile(at: pos)
            animateTileChange(at: pos, state: t, isBlinking: isBlinking)
        }
    }

    // Slide a moving block to its new resting cell. The leap happens during the
    // dark frame of a blink, so a quick snap reads as "it moved while unseen."
    func moveMover(index: Int, to cell: TilePos) {
        guard index < moverNodes.count else { return }
        let node = moverNodes[index]
        let dest = tileCenter(col: cell.col, row: cell.row)
        node.removeAllActions()
        let move = SKAction.move(to: dest, duration: 0.16)
        move.timingMode = .easeInEaseOut
        let squash = SKAction.sequence([
            SKAction.scale(to: 1.12, duration: 0.08),
            SKAction.scale(to: 1.0, duration: 0.1)
        ])
        node.run(SKAction.group([move, squash]))
    }

    private func animateTileChange(at pos: TilePos, state: TileState, isBlinking: Bool) {
        let node = nodes[pos.row][pos.col]

        switch state.kind {
        case .phaseWall:
            let targetAlpha: CGFloat = isBlinking ? 0.15 : 1.0
            node.run(SKAction.fadeAlpha(to: targetAlpha, duration: 0.1))

        case .ghostBridge:
            let targetAlpha: CGFloat = isBlinking ? 0.9 : 0.15
            node.run(SKAction.fadeAlpha(to: targetAlpha, duration: 0.12))

        case .laser:
            let beam = node.childNode(withName: "laserBeam")
            let targetAlpha: CGFloat = state.laserActive ? 1.0 : 0.1
            beam?.run(SKAction.fadeAlpha(to: targetAlpha, duration: 0.08))
            node.run(SKAction.fadeAlpha(to: state.laserActive ? 1.0 : 0.15, duration: 0.08))

        case .timeDoor:
            let door = node.childNode(withName: "doorShape") as? SKShapeNode
            if state.doorOpen {
                door?.run(SKAction.sequence([
                    SKAction.scale(to: 0.1, duration: 0.15),
                    SKAction.fadeOut(withDuration: 0.05)
                ]))
            } else {
                door?.setScale(0.1)
                door?.alpha = 0
                door?.run(SKAction.group([
                    SKAction.scale(to: 1.0, duration: 0.2),
                    SKAction.fadeIn(withDuration: 0.2)
                ]))
            }

        case .collectible:
            if state.collected {
                let burst = collectBurst(at: node.position)
                node.parent?.addChild(burst)
                node.run(SKAction.sequence([
                    SKAction.scale(to: 1.4, duration: 0.08),
                    SKAction.fadeOut(withDuration: 0.12),
                    SKAction.removeFromParent()
                ]))
            }

        default: break
        }
    }

    private func collectBurst(at pos: CGPoint) -> SKEmitterNode {
        let emitter = SKEmitterNode()
        emitter.position = pos
        emitter.particleBirthRate = 80
        emitter.numParticlesToEmit = 20
        emitter.particleLifetime = 0.4
        emitter.particleSpeed = 60
        emitter.particleSpeedRange = 40
        emitter.emissionAngleRange = .pi * 2
        emitter.particleScale = 0.08
        emitter.particleScaleRange = 0.04
        emitter.particleAlpha = 1.0
        emitter.particleAlphaSpeed = -2.5
        emitter.particleColor = UIColor(hex: "#4FC3F7")
        emitter.particleColorBlendFactor = 1.0
        emitter.zPosition = 10
        // auto-remove
        let wait = SKAction.wait(forDuration: 0.6)
        let remove = SKAction.removeFromParent()
        emitter.run(SKAction.sequence([wait, remove]))
        return emitter
    }

    // MARK: - Helpers

    func tileCenter(col: Int, row: Int) -> CGPoint {
        CGPoint(
            x: origin.x + CGFloat(col) * tileSize + tileSize / 2,
            y: origin.y + CGFloat(blueprint.rows - 1 - row) * tileSize + tileSize / 2
        )
    }

    func tilePos(at point: CGPoint) -> TilePos? {
        let c = Int((point.x - origin.x) / tileSize)
        let r = blueprint.rows - 1 - Int((point.y - origin.y) / tileSize)
        guard c >= 0, r >= 0, c < blueprint.cols, r < blueprint.rows else { return nil }
        return TilePos(col: c, row: r)
    }
}