import UIKit
import SpriteKit

// MARK: - StageViewController
// Hosts the SpriteKit view for a single stage.
// Receives blueprint, reports result back via closure.

final class StageViewController: UIViewController {
    var blueprint: StageBlueprint!
    var onComplete: ((SessionResult) -> Void)?
    var onQuit: (() -> Void)?

    private var skView: SKView!
    private var scene: StageScene!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Palette.bg
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // Only set up once; retry guard via scene presence
        guard skView == nil else { return }
        setupSKView()
    }

    override var prefersStatusBarHidden: Bool { true }
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }

    private func setupSKView() {
        skView = SKView(frame: view.bounds)
        skView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        skView.ignoresSiblingOrder = true
        skView.backgroundColor = UIColor(hex: "#0A0A0F")
        view.addSubview(skView)

        let scene = StageScene(size: view.bounds.size)
        scene.scaleMode = .resizeFill
        scene.blueprint = blueprint
        scene.onSessionComplete = { [weak self] result in
            DispatchQueue.main.async {
                self?.showResult(result)
            }
        }
        scene.onQuit = { [weak self] in
            self?.onQuit?()
        }
        self.scene = scene
        skView.presentScene(scene)
    }

    private func showResult(_ result: SessionResult) {
        let overlay = ResultOverlay(result: result, blueprint: blueprint)
        overlay.translatesAutoresizingMaskIntoConstraints = false
        overlay.alpha = 0
        view.addSubview(overlay)
        NSLayoutConstraint.activate([
            overlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlay.topAnchor.constraint(equalTo: view.topAnchor),
            overlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        overlay.onContinue = { [weak self] in
            self?.onComplete?(result)
        }
        overlay.onRetry = { [weak self] in
            guard let self else { return }
            overlay.removeFromSuperview()
            self.skView?.removeFromSuperview()
            self.skView = nil
            self.scene = nil
            self.setupSKView()
        }
        UIView.animate(withDuration: 0.3) { overlay.alpha = 1 }
    }
}