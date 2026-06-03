import UIKit

// MARK: - StageSelectViewController
// Hosts ChapterSelectView and handles navigation to StageViewController.

final class StageSelectViewController: UIViewController {
    private var selectView: ChapterSelectView!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Palette.bg

        selectView = ChapterSelectView(stages: StageLibrary.all())
        selectView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(selectView)
        NSLayoutConstraint.activate([
            selectView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            selectView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            selectView.topAnchor.constraint(equalTo: view.topAnchor),
            selectView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])

        selectView.onStageSelected = { [weak self] blueprint in
            self?.launchStage(blueprint)
        }

        selectView.onBack = { [weak self] in
            self?.dismiss(animated: true)
        }
    }

    override var prefersStatusBarHidden: Bool { true }
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }

    private func launchStage(_ blueprint: StageBlueprint) {
        let vc = StageViewController()
        vc.blueprint = blueprint
        vc.modalPresentationStyle = .fullScreen
        vc.onComplete = { [weak self] result in
            self?.handleResult(result, blueprint: blueprint)
        }
        vc.onQuit = { [weak self] in
            self?.dismiss(animated: true) {
                self?.selectView.reload()
            }
        }
        present(vc, animated: true)
    }

    private func handleResult(_ result: SessionResult, blueprint: StageBlueprint) {
        // Dismiss stage VC, reload select
        dismiss(animated: true) { [weak self] in
            self?.selectView.reload()
            // Auto-advance to next stage if available
            if let next = StageLibrary.stage(id: blueprint.id + 1) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    self?.launchStage(next)
                }
            }
        }
    }
}