import SpriteKit
import UIKit

// MARK: - StageHUD
// In-game overlay: timer, blink counter, quit button.
// Deliberately asymmetric layout — not a standard HUD template.

final class StageHUD: SKNode {
    var onQuit: (() -> Void)?

    private let timeLabel: SKLabelNode
    private let blinkBar: BlinkBarNode
    private let titleLabel: SKLabelNode
    private let quitBtn: SKNode
    private let blinkHint: SKLabelNode
    private var blinkStateLabel: SKLabelNode

    private let sceneSize: CGSize
    private let blueprint: StageBlueprint
    private let safeTop: CGFloat
    private let safeBottom: CGFloat

    init(size: CGSize, blueprint: StageBlueprint, safeTop: CGFloat = 0, safeBottom: CGFloat = 0) {
        self.sceneSize = size
        self.blueprint = blueprint
        self.safeTop = safeTop
        self.safeBottom = safeBottom

        timeLabel = SKLabelNode(fontNamed: "Menlo")
        blinkBar = BlinkBarNode(limit: blueprint.blinkLimit)
        titleLabel = SKLabelNode(fontNamed: "Helvetica Neue")
        quitBtn = SKNode()
        blinkHint = SKLabelNode(fontNamed: "Menlo")
        blinkStateLabel = SKLabelNode(fontNamed: "Menlo")

        super.init()
        buildLayout(size: size)
    }

    required init?(coder: NSCoder) { fatalError() }

    private func buildLayout(size: CGSize) {
        let topY = size.height - safeTop - 36

        // Stage title — centered, so it doesn't collide with quit btn (left) or timer (right)
        titleLabel.text = blueprint.title.uppercased()
        titleLabel.fontSize = 11
        titleLabel.fontColor = Palette.skAccent.withAlphaComponent(0.6)
        titleLabel.horizontalAlignmentMode = .center
        titleLabel.position = CGPoint(x: size.width / 2, y: topY)
        addChild(titleLabel)

        // Timer — top right, mono
        timeLabel.text = "00:00"
        timeLabel.fontSize = 22
        timeLabel.fontColor = Palette.skAccent
        timeLabel.horizontalAlignmentMode = .right
        timeLabel.position = CGPoint(x: size.width - 20, y: topY - 4)
        addChild(timeLabel)

        // Blink dots + hint — pinned to the bottom of the reserve, just above
        // the home indicator and below the D-pad cluster.
        let hintY = safeBottom + 14
        let dotsY = hintY + 18

        blinkBar.position = CGPoint(x: size.width / 2, y: dotsY)
        addChild(blinkBar)

        blinkHint.text = "HOLD CENTER · BLINK"
        blinkHint.fontSize = 10
        blinkHint.fontColor = Palette.skAccent.withAlphaComponent(0.35)
        blinkHint.horizontalAlignmentMode = .center
        blinkHint.position = CGPoint(x: size.width / 2, y: hintY)
        addChild(blinkHint)

        // Blink state indicator
        blinkStateLabel.text = ""
        blinkStateLabel.fontSize = 13
        blinkStateLabel.fontColor = Palette.skAccent
        blinkStateLabel.horizontalAlignmentMode = .center
        blinkStateLabel.position = CGPoint(x: size.width / 2, y: size.height / 2 - 80)
        blinkStateLabel.alpha = 0
        addChild(blinkStateLabel)

        // Quit button — top left corner
        let quitBg = SKShapeNode(rectOf: CGSize(width: 36, height: 24), cornerRadius: 4)
        quitBg.fillColor = Palette.surface
        quitBg.strokeColor = Palette.skAccent.withAlphaComponent(0.3)
        quitBg.lineWidth = 1
        let quitLabel = SKLabelNode(text: "✕")
        quitLabel.fontSize = 13
        quitLabel.fontColor = Palette.skAccent.withAlphaComponent(0.7)
        quitLabel.verticalAlignmentMode = .center
        quitBg.addChild(quitLabel)
        quitBtn.addChild(quitBg)
        quitBtn.position = CGPoint(x: 36, y: topY + 8)
        quitBtn.name = "quitBtn"
        addChild(quitBtn)
    }

    func updateTime(_ elapsed: Double) {
        let m = Int(elapsed) / 60
        let s = Int(elapsed) % 60
        timeLabel.text = String(format: "%02d:%02d", m, s)
    }

    func updateBlinks(_ count: Int, limit: Int) {
        blinkBar.update(used: count, limit: limit)
    }

    func showBlinkState(_ active: Bool) {
        blinkStateLabel.removeAllActions()
        if active {
            blinkStateLabel.text = "· BLINKING ·"
            blinkStateLabel.alpha = 1
            let pulse = SKAction.sequence([
                SKAction.fadeAlpha(to: 0.4, duration: 0.3),
                SKAction.fadeAlpha(to: 1.0, duration: 0.3)
            ])
            blinkStateLabel.run(SKAction.repeatForever(pulse))
        } else {
            blinkStateLabel.removeAllActions()
            blinkStateLabel.run(SKAction.fadeOut(withDuration: 0.2))
        }
    }

    func flashCollect() {
        let flash = SKLabelNode(text: "+1")
        flash.fontSize = 16
        flash.fontColor = Palette.skAccent
        flash.fontName = "Menlo"
        flash.position = CGPoint(x: sceneSize.width / 2, y: sceneSize.height * 0.65)
        flash.zPosition = 60
        addChild(flash)
        flash.run(SKAction.sequence([
            SKAction.group([
                SKAction.moveBy(x: 0, y: 20, duration: 0.4),
                SKAction.fadeOut(withDuration: 0.4)
            ]),
            SKAction.removeFromParent()
        ]))
    }

    func handleTouch(at point: CGPoint) -> Bool {
        // Keep in sync with buildLayout's topY.
        let topY = sceneSize.height - safeTop - 36
        let quitFrame = CGRect(x: 8, y: topY - 10, width: 60, height: 40)
        if quitFrame.contains(point) {
            onQuit?()
            return true
        }
        return false
    }
}

// MARK: - BlinkBarNode
// Visual blink counter — dots that dim as blinks are used.

final class BlinkBarNode: SKNode {
    private var dots: [SKShapeNode] = []
    private let limit: Int

    init(limit: Int) {
        self.limit = limit
        super.init()
        buildDots()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func buildDots() {
        let spacing: CGFloat = 14
        let total = CGFloat(limit) * spacing
        for i in 0..<limit {
            let dot = SKShapeNode(circleOfRadius: 4)
            dot.fillColor = Palette.skAccent
            dot.strokeColor = .clear
            dot.position = CGPoint(x: CGFloat(i) * spacing - total / 2 + spacing / 2, y: 0)
            addChild(dot)
            dots.append(dot)
        }
    }

    func update(used: Int, limit: Int) {
        for (i, dot) in dots.enumerated() {
            let active = i >= used
            dot.run(SKAction.fadeAlpha(to: active ? 1.0 : 0.2, duration: 0.15))
            if !active && i == used - 1 {
                // flash the just-used dot
                dot.run(SKAction.sequence([
                    SKAction.scale(to: 1.6, duration: 0.08),
                    SKAction.scale(to: 1.0, duration: 0.1)
                ]))
            }
        }
    }
}