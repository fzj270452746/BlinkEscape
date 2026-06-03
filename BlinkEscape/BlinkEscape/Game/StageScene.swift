import SpriteKit
import UIKit

// MARK: - StageScene
// Main SpriteKit scene for a single stage.
// Input: DPad buttons + swipe gestures + hold on grid to blink.

final class StageScene: SKScene {
    var blueprint: StageBlueprint!
    var onSessionComplete: ((SessionResult) -> Void)?
    var onQuit: (() -> Void)?

    private var board: BoardRuntime!
    private var session: SessionFlow!
    private var blinkEngine: BlinkEngine!
    private var tileMutation: TileMutation!
    private var playerNode: PlayerNode!
    private var hud: StageHUD!
    private var dpad: DPadNode!

    private var tileSize: CGFloat = 40
    private var gridOrigin: CGPoint = .zero
    private var safeTopInset: CGFloat = 0
    private var safeBottomInset: CGFloat = 0
    private var isDead = false
    private var isHolding = false
    private var swipeOrigin: CGPoint?

    // MARK: - Lifecycle

    override func didMove(to view: SKView) {
        backgroundColor = Palette.skBg
        computeLayout()
        setupBoard()
        setupPlayer()
        setupDPad()
        setupHUD()
        setupBlinkEngine()
        addGridBackground()
        session.start()
    }

    override func willMove(from view: SKView) {
        session.pause()
    }

    // MARK: - Layout

    private func computeLayout() {
        let safeInsets = view?.safeAreaInsets ?? .zero
        safeTopInset = safeInsets.top
        safeBottomInset = safeInsets.bottom

        // Reserve a band at the top for the HUD (title/timer/quit) and a band
        // at the bottom for the D-pad + blink hint. The grid is centred in
        // whatever vertical space remains between them. Both bands scale with
        // the safe area so nothing tucks under the notch or home indicator.
        let topReserve = safeInsets.top + 64
        let bottomReserve = safeInsets.bottom + 196   // d-pad cluster + hint + dots
        let sideMargin: CGFloat = 16

        let availW = size.width - sideMargin * 2
        let availH = size.height - topReserve - bottomReserve
        // Fit the whole grid in the available box — never force a minimum that
        // would push tiles under the controls on short (iPad-compat) windows.
        let ts = min(availW / CGFloat(blueprint.cols), availH / CGFloat(blueprint.rows))
        tileSize = min(ts, 50)

        let gridW = tileSize * CGFloat(blueprint.cols)
        let gridH = tileSize * CGFloat(blueprint.rows)
        // Centre of the free band, measured in scene coords (y grows upward).
        let bandMidY = bottomReserve + availH / 2
        gridOrigin = CGPoint(
            x: (size.width - gridW) / 2,
            y: bandMidY - gridH / 2
        )
    }

    // MARK: - Setup

    private func setupBoard() {
        board = BoardRuntime(blueprint: blueprint)
        session = SessionFlow(blueprint: blueprint)
        tileMutation = TileMutation(
            scene: self, blueprint: blueprint,
            tileSize: tileSize, origin: gridOrigin
        )

        board.onMutation = { [weak self] positions in
            guard let self else { return }
            self.tileMutation.applyMutation(
                at: positions, board: self.board,
                isBlinking: self.blinkEngine?.isBlinking ?? false
            )
        }
        board.onPlayerMoved = { [weak self] _, to in
            guard let self else { return }
            let pos = self.tileMutation.tileCenter(col: to.col, row: to.row)
            self.playerNode.moveTo(pos)
        }
        board.onCollected = { [weak self] _ in
            self?.session.recordCollected()
            self?.playerNode.playCollect()
            self?.hud.flashCollect()
            HapticEngine.collect()
        }
        board.onExitReached = { [weak self] in
            HapticEngine.win()
            self?.handleComplete()
        }
        board.onDeath = { [weak self] in
            HapticEngine.death()
            self?.handleDeath()
        }
        board.onMoverMoved = { [weak self] index, cell in
            self?.tileMutation.moveMover(index: index, to: cell)
        }

        session.onTick = { [weak self] t in
            self?.hud.updateTime(t)
        }
        session.onBlinkCountChanged = { [weak self] n in
            self?.hud.updateBlinks(n, limit: self?.blueprint.blinkLimit ?? 0)
        }
        session.onComplete = { [weak self] result in
            self?.onSessionComplete?(result)
        }
    }

    private func setupPlayer() {
        playerNode = PlayerNode()
        let startPos = tileMutation.tileCenter(col: board.playerPos.col, row: board.playerPos.row)
        playerNode.position = startPos
        addChild(playerNode)
    }

    private func setupDPad() {
        dpad = DPadNode()
        // Centre the cross within the bottom reserve, above the blink hint/dots.
        // Cluster half-height ≈ 70pt; keep it clear of the home indicator.
        let dpadCenterY = safeBottomInset + 96
        dpad.position = CGPoint(x: size.width / 2, y: dpadCenterY)
        dpad.zPosition = 50
        addChild(dpad)
    }

    private func setupHUD() {
        hud = StageHUD(size: size, blueprint: blueprint,
                       safeTop: safeTopInset, safeBottom: safeBottomInset)
        hud.zPosition = 60
        hud.onQuit = { [weak self] in self?.onQuit?() }
        addChild(hud)
    }

    private func setupBlinkEngine() {
        blinkEngine = BlinkEngine(scene: self, board: board, session: session)
        blinkEngine.onBlinkBegan = { [weak self] in
            HapticEngine.blink()
            self?.playerNode.playBlinkClose()
            self?.hud.showBlinkState(true)
        }
        blinkEngine.onBlinkEnded = { [weak self] _ in
            self?.hud.showBlinkState(false)
        }
    }

    private func addGridBackground() {
        let gridW = tileSize * CGFloat(blueprint.cols)
        let gridH = tileSize * CGFloat(blueprint.rows)
        let bg = SKShapeNode(
            rectOf: CGSize(width: gridW + 4, height: gridH + 4),
            cornerRadius: 4
        )
        bg.fillColor = Palette.bg
        bg.strokeColor = Palette.skAccent.withAlphaComponent(0.2)
        bg.lineWidth = 1
        bg.position = CGPoint(x: gridOrigin.x + gridW / 2, y: gridOrigin.y + gridH / 2)
        bg.zPosition = 0
        addChild(bg)
    }

    // MARK: - Touch handling

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first, !isDead else { return }
        let loc = touch.location(in: self)

        if hud.handleTouch(at: loc) { return }

        if let dir = dpad.handleTouch(at: loc) {
            moveInDirection(dir)
            return
        }

        // Tap/hold on the grid = blink
        if isInsideGrid(loc) {
            isHolding = true
            blinkEngine.beginBlink(at: touch.timestamp)
            return
        }

        swipeOrigin = loc
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first, !isHolding else { return }
        guard let origin = swipeOrigin else { return }
        let loc = touch.location(in: self)
        let dx = loc.x - origin.x
        let dy = loc.y - origin.y
        guard abs(dx) > 20 || abs(dy) > 20 else { return }
        if abs(dx) > abs(dy) {
            moveInDirection(dx > 0 ? .right : .left)
        } else {
            moveInDirection(dy > 0 ? .up : .down)
        }
        swipeOrigin = nil
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        swipeOrigin = nil
        if isHolding {
            isHolding = false
            blinkEngine.endBlink(at: touch.timestamp)
        }
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        swipeOrigin = nil
        if isHolding {
            isHolding = false
            blinkEngine.endBlink(at: touch.timestamp)
        }
    }

    private func isInsideGrid(_ point: CGPoint) -> Bool {
        let gridW = tileSize * CGFloat(blueprint.cols)
        let gridH = tileSize * CGFloat(blueprint.rows)
        return CGRect(x: gridOrigin.x, y: gridOrigin.y, width: gridW, height: gridH).contains(point)
    }

    // MARK: - Movement

    private func moveInDirection(_ dir: DPadNode.DPadDirection) {
        guard !isDead else { return }
        let cur = board.playerPos
        let dest: TilePos
        switch dir {
        case .up:    dest = TilePos(col: cur.col, row: cur.row - 1)
        case .down:  dest = TilePos(col: cur.col, row: cur.row + 1)
        case .left:  dest = TilePos(col: cur.col - 1, row: cur.row)
        case .right: dest = TilePos(col: cur.col + 1, row: cur.row)
        }
        if board.canMove(to: dest) {
            board.movePlayer(to: dest)
            HapticEngine.move()
        } else {
            bumpAnimation(toward: dir)
            session.recordError()
            HapticEngine.bump()
        }
    }

    private func bumpAnimation(toward dir: DPadNode.DPadDirection) {
        let d: CGPoint
        switch dir {
        case .up:    d = CGPoint(x: 0,  y:  6)
        case .down:  d = CGPoint(x: 0,  y: -6)
        case .left:  d = CGPoint(x: -6, y:  0)
        case .right: d = CGPoint(x:  6, y:  0)
        }
        playerNode.run(SKAction.sequence([
            SKAction.moveBy(x: d.x, y: d.y, duration: 0.06),
            SKAction.moveBy(x: -d.x, y: -d.y, duration: 0.06)
        ]))
    }

    // MARK: - Events

    private func handleComplete() {
        session.complete(totalCollectibles: blueprint.collectibles.count)
        let flash = SKSpriteNode(color: Palette.skExit.withAlphaComponent(0.3), size: size)
        flash.position = CGPoint(x: size.width / 2, y: size.height / 2)
        flash.zPosition = 90
        addChild(flash)
        flash.run(SKAction.sequence([
            SKAction.fadeOut(withDuration: 0.5),
            SKAction.removeFromParent()
        ]))
    }

    private func handleDeath() {
        guard !isDead else { return }
        isDead = true
        session.pause()
        playerNode.playDeath()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) { [weak self] in
            self?.resetAfterDeath()
        }
    }

    private func resetAfterDeath() {
        isDead = false
        session.recordError()
        board.respawn()
        let startPos = tileMutation.tileCenter(col: board.playerPos.col, row: board.playerPos.row)
        playerNode.position = startPos
        session.resume()
    }
}