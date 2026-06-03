import SpriteKit

// MARK: - BlinkEngine
// Handles the blink gesture, visual transition, and coordinates
// BoardRuntime + SessionFlow during a blink event.

final class BlinkEngine {
    private weak var scene: SKScene?
    private let board: BoardRuntime
    private let session: SessionFlow
    private var blinkOverlay: SKSpriteNode?
    private var blinkStartTime: TimeInterval = 0
    private(set) var isBlinking = false

    var onBlinkBegan: (() -> Void)?
    var onBlinkEnded: ((Double) -> Void)?  // world-time duration

    init(scene: SKScene, board: BoardRuntime, session: SessionFlow) {
        self.scene = scene
        self.board = board
        self.session = session
        setupOverlay()
    }

    private func setupOverlay() {
        guard let scene else { return }
        let overlay = SKSpriteNode(color: .black, size: scene.size)
        overlay.position = CGPoint(x: scene.size.width / 2, y: scene.size.height / 2)
        overlay.zPosition = 100
        overlay.alpha = 0
        overlay.name = "blinkOverlay"
        scene.addChild(overlay)
        blinkOverlay = overlay
    }

    func beginBlink(at time: TimeInterval) {
        guard !isBlinking, !session.blinkLimitReached else { return }
        isBlinking = true
        blinkStartTime = time
        board.beginBlink()
        session.recordBlink()
        onBlinkBegan?()
        animateClose()
    }

    func endBlink(at time: TimeInterval) {
        guard isBlinking else { return }
        isBlinking = false
        let realDuration = time - blinkStartTime
        board.endBlink(duration: realDuration)
        onBlinkEnded?(realDuration)
        animateOpen()
    }

    private func animateClose() {
        guard let overlay = blinkOverlay else { return }
        overlay.removeAllActions()
        // Rapid close: 0.12s fade to black with slight scale distortion
        let fade = SKAction.fadeAlpha(to: 0.92, duration: 0.12)
        fade.timingMode = .easeIn
        overlay.run(fade)
        // Scanline flicker
        addScanlineFlicker()
    }

    private func animateOpen() {
        guard let overlay = blinkOverlay, let scene else { return }
        overlay.removeAllActions()
        // Brief hold then open
        let hold = SKAction.wait(forDuration: 0.05)
        let open = SKAction.fadeAlpha(to: 0, duration: 0.18)
        open.timingMode = .easeOut
        overlay.run(SKAction.sequence([hold, open]))
        // Chromatic aberration flash
        addOpenFlash(in: scene)
    }

    private func addScanlineFlicker() {
        guard let scene else { return }
        let line = SKSpriteNode(color: Palette.skAccent.withAlphaComponent(0.15),
                                size: CGSize(width: scene.size.width, height: 2))
        line.position = CGPoint(x: scene.size.width / 2, y: scene.size.height * 0.5)
        line.zPosition = 101
        line.name = "scanline"
        scene.addChild(line)
        let move = SKAction.moveBy(x: 0, y: -scene.size.height, duration: 0.3)
        let remove = SKAction.removeFromParent()
        line.run(SKAction.sequence([move, remove]))
    }

    private func addOpenFlash(in scene: SKScene) {
        let flash = SKSpriteNode(color: Palette.skAccent.withAlphaComponent(0.25),
                                 size: scene.size)
        flash.position = CGPoint(x: scene.size.width / 2, y: scene.size.height / 2)
        flash.zPosition = 99
        scene.addChild(flash)
        let fade = SKAction.fadeOut(withDuration: 0.25)
        let remove = SKAction.removeFromParent()
        flash.run(SKAction.sequence([fade, remove]))
    }
}