import SpriteKit

// MARK: - PlayerNode
// Visual representation of the player character.

final class PlayerNode: SKNode {
    private let body: SKShapeNode
    private let eyeL: SKShapeNode
    private let eyeR: SKShapeNode
    private let trail: SKNode

    override init() {
        let r: CGFloat = 10
        body = SKShapeNode(circleOfRadius: r)
        body.fillColor = Palette.skPlayer
        body.strokeColor = Palette.skAccent
        body.lineWidth = 1.5

        eyeL = SKShapeNode(circleOfRadius: 2.5)
        eyeL.fillColor = Palette.skBg
        eyeL.strokeColor = .clear
        eyeL.position = CGPoint(x: -3.5, y: 3)

        eyeR = SKShapeNode(circleOfRadius: 2.5)
        eyeR.fillColor = Palette.skBg
        eyeR.strokeColor = .clear
        eyeR.position = CGPoint(x: 3.5, y: 3)

        trail = SKNode()

        super.init()
        addChild(body)
        addChild(eyeL)
        addChild(eyeR)
        addChild(trail)
        zPosition = 5
    }

    required init?(coder: NSCoder) { fatalError() }

    func moveTo(_ pos: CGPoint, duration: Double = 0.12) {
        let move = SKAction.move(to: pos, duration: duration)
        move.timingMode = .easeInEaseOut
        addTrailDot(at: position)
        run(move)
    }

    func playBlinkClose() {
        let close = SKAction.scaleY(to: 0.05, duration: 0.1)
        let open  = SKAction.scaleY(to: 1.0,  duration: 0.15)
        eyeL.run(SKAction.sequence([close, open]))
        eyeR.run(SKAction.sequence([close, open]))
        // body pulse
        let pulse = SKAction.sequence([
            SKAction.scale(to: 0.85, duration: 0.1),
            SKAction.scale(to: 1.0,  duration: 0.15)
        ])
        body.run(pulse)
    }

    func playDeath() {
        let shake = SKAction.sequence([
            SKAction.moveBy(x: -4, y: 0, duration: 0.04),
            SKAction.moveBy(x:  8, y: 0, duration: 0.04),
            SKAction.moveBy(x: -8, y: 0, duration: 0.04),
            SKAction.moveBy(x:  4, y: 0, duration: 0.04),
        ])
        run(shake)
        body.run(SKAction.sequence([
            SKAction.colorize(with: UIColor(hex: "#FF4444"), colorBlendFactor: 1.0, duration: 0.1),
            SKAction.wait(forDuration: 0.3),
            SKAction.colorize(with: UIColor(hex: "#E0F7FA"), colorBlendFactor: 1.0, duration: 0.2)
        ]))
    }

    func playCollect() {
        let bounce = SKAction.sequence([
            SKAction.scale(to: 1.3, duration: 0.08),
            SKAction.scale(to: 1.0, duration: 0.1)
        ])
        run(bounce)
    }

    private func addTrailDot(at pos: CGPoint) {
        let dot = SKShapeNode(circleOfRadius: 3)
        dot.fillColor = Palette.skAccent.withAlphaComponent(0.4)
        dot.strokeColor = .clear
        dot.position = pos
        dot.zPosition = 4
        trail.addChild(dot)
        dot.run(SKAction.sequence([
            SKAction.group([
                SKAction.fadeOut(withDuration: 0.3),
                SKAction.scale(to: 0.3, duration: 0.3)
            ]),
            SKAction.removeFromParent()
        ]))
    }
}