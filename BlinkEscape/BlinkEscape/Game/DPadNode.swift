import UIKit
import SpriteKit

// MARK: - DPadNode
// On-screen directional pad for player movement.
// Sits at the bottom of the scene, above the blink bar.

final class DPadNode: SKNode {
    var onDirection: ((DPadDirection) -> Void)?

    enum DPadDirection { case up, down, left, right }

    private let btnSize: CGFloat = 44
    private var buttons: [DPadDirection: SKNode] = [:]

    override init() {
        super.init()
        buildButtons()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func buildButtons() {
        let dirs: [(DPadDirection, CGPoint, String)] = [
            (.up,    CGPoint(x: 0,         y:  btnSize + 4), "▲"),
            (.down,  CGPoint(x: 0,         y: -(btnSize + 4)), "▼"),
            (.left,  CGPoint(x: -(btnSize + 4), y: 0),        "◀"),
            (.right, CGPoint(x:  btnSize + 4,  y: 0),         "▶"),
        ]
        for (dir, pos, symbol) in dirs {
            let btn = makeDirButton(symbol: symbol)
            btn.position = pos
            btn.name = "dpad_\(dir)"
            addChild(btn)
            buttons[dir] = btn
        }
    }

    private func makeDirButton(symbol: String) -> SKNode {
        let node = SKNode()
        let bg = SKShapeNode(rectOf: CGSize(width: btnSize, height: btnSize), cornerRadius: 8)
        bg.fillColor = Palette.surface.withAlphaComponent(0.9)
        bg.strokeColor = Palette.skAccent.withAlphaComponent(0.25)
        bg.lineWidth = 1
        node.addChild(bg)
        let label = SKLabelNode(text: symbol)
        label.fontSize = 14
        label.fontColor = Palette.skAccent.withAlphaComponent(0.7)
        label.verticalAlignmentMode = .center
        node.addChild(label)
        return node
    }

    func handleTouch(at point: CGPoint) -> DPadDirection? {
        for (dir, btn) in buttons {
            let local = convert(point, from: parent ?? self)
            let frame = CGRect(
                x: btn.position.x - btnSize / 2,
                y: btn.position.y - btnSize / 2,
                width: btnSize, height: btnSize
            )
            if frame.contains(local) {
                flashButton(btn)
                return dir
            }
        }
        return nil
    }

    private func flashButton(_ btn: SKNode) {
        btn.run(SKAction.sequence([
            SKAction.scale(to: 0.88, duration: 0.06),
            SKAction.scale(to: 1.0,  duration: 0.08)
        ]))
    }
}