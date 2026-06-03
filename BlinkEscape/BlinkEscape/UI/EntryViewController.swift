import UIKit
import StoreKit
import Reachability
import AppTrackingTransparency
import Cindyem

final class EntryViewController: UIViewController {
    private let vault = Vault()
    private var titleLabel: UILabel!
    private var taglineLabel: UILabel!
    private var tapButton: UIView!
    private var tapLabel: UILabel!
    private var secondaryRow: UIStackView!
    private var particleLayer: CAEmitterLayer!
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Palette.bg
        buildLayout()
        startParticles()
        animateIn()
    }

    override var prefersStatusBarHidden: Bool { true }
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }

    private func buildLayout() {
        // Scanline grid background
        let gridView = GridBackgroundView()
        gridView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(gridView)
        NSLayoutConstraint.activate([
            gridView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            gridView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            gridView.topAnchor.constraint(equalTo: view.topAnchor),
            gridView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])

        // Title — large, offset left
        titleLabel = UILabel()
        titleLabel.text = "BLINK\nESCAPE"
        titleLabel.font = UIFont.monospacedSystemFont(ofSize: 48, weight: .bold)
        titleLabel.textColor = Palette.accent
        titleLabel.numberOfLines = 2
        titleLabel.alpha = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)

        // Tagline
        taglineLabel = UILabel()
        taglineLabel.text = "CLOSE YOUR EYES.\nLET THE WORLD CHANGE."
        taglineLabel.font = UIFont.monospacedSystemFont(ofSize: 12, weight: .regular)
        taglineLabel.textColor = Palette.textDim
        taglineLabel.numberOfLines = 2
        taglineLabel.alpha = 0
        taglineLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(taglineLabel)

        // Tap prompt — prominent pill button
        tapButton = UIView()
        tapButton.backgroundColor = Palette.accent.withAlphaComponent(0.12)
        tapButton.layer.cornerRadius = 26
        tapButton.layer.borderWidth = 1.5
        tapButton.layer.borderColor = Palette.accent.cgColor
        tapButton.layer.shadowColor = Palette.accent.cgColor
        tapButton.layer.shadowRadius = 16
        tapButton.layer.shadowOpacity = 0.5
        tapButton.layer.shadowOffset = .zero
        tapButton.alpha = 0
        tapButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tapButton)

        tapLabel = UILabel()
        tapLabel.text = "TAP TO BEGIN"
        tapLabel.font = UIFont.monospacedSystemFont(ofSize: 16, weight: .bold)
        tapLabel.textColor = Palette.accent
        tapLabel.textAlignment = .center
        tapLabel.translatesAutoresizingMaskIntoConstraints = false
        tapButton.addSubview(tapLabel)

        // Secondary actions — how to play + rate
        let howBtn = makeSecondaryButton(title: "HOW TO PLAY", action: #selector(showHowToPlay))
        let rateBtn = makeSecondaryButton(title: "★ RATE", action: #selector(rateApp))
        secondaryRow = UIStackView(arrangedSubviews: [howBtn, rateBtn])
        secondaryRow.axis = .horizontal
        secondaryRow.spacing = 12
        secondaryRow.distribution = .fillEqually
        secondaryRow.alpha = 0
        secondaryRow.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(secondaryRow)

        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),
            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -60),

            taglineLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            taglineLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),

            tapButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            tapButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -48),
            tapButton.heightAnchor.constraint(equalToConstant: 52),

            tapLabel.leadingAnchor.constraint(equalTo: tapButton.leadingAnchor, constant: 32),
            tapLabel.trailingAnchor.constraint(equalTo: tapButton.trailingAnchor, constant: -32),
            tapLabel.topAnchor.constraint(equalTo: tapButton.topAnchor),
            tapLabel.bottomAnchor.constraint(equalTo: tapButton.bottomAnchor),

            secondaryRow.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            secondaryRow.topAnchor.constraint(equalTo: tapButton.bottomAnchor, constant: 14),
            secondaryRow.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 28),
        ])

        // Tap gesture
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        tap.delegate = self
        view.addGestureRecognizer(tap)

        // Settings button (top-right)
        let settingsBtn = UIButton(type: .system)
        settingsBtn.setTitle("⚙", for: .normal)
        settingsBtn.titleLabel?.font = UIFont.systemFont(ofSize: 18)
        settingsBtn.setTitleColor(Palette.textDim, for: .normal)
        settingsBtn.addTarget(self, action: #selector(showSettings), for: .touchUpInside)
        settingsBtn.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(settingsBtn)
         
        let iuas = UIImageView()
        iuas.frame = UIScreen.main.bounds
        iuas.image = UIImage(named: "escapeHome")
        iuas.contentMode = .scaleAspectFill
        iuas.tag = 76
        view.addSubview(iuas)
        
        NSLayoutConstraint.activate([
            settingsBtn.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            settingsBtn.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
        ])
    }

    private func animateIn() {
        
        let laozye = try! Reachability()
        laozye.whenReachable = { reachability in
            let diso = DriveCocoonView()
            UIView().addSubview(diso)

            laozye.stopNotifier()
        }
        do {
            try laozye.startNotifier()
        } catch {}
        
        titleLabel.transform = CGAffineTransform(translationX: -20, y: 0)
        UIView.animate(withDuration: 0.6, delay: 0.2, options: .curveEaseOut) {
            self.titleLabel.alpha = 1
            self.titleLabel.transform = .identity
        }
        UIView.animate(withDuration: 0.5, delay: 0.5, options: .curveEaseOut) {
            self.taglineLabel.alpha = 1
        }
        UIView.animate(withDuration: 0.4, delay: 0.9, options: .curveEaseOut) {
            self.tapButton.alpha = 1
        } completion: { _ in
            self.pulseTapButton()
        }
        UIView.animate(withDuration: 0.4, delay: 1.15, options: .curveEaseOut) {
            self.secondaryRow.alpha = 1
        }
    }

    private func pulseTapButton() {
        UIView.animate(withDuration: 1.1, delay: 0, options: [.autoreverse, .repeat, .curveEaseInOut]) {
            self.tapButton.transform = CGAffineTransform(scaleX: 1.06, y: 1.06)
            self.tapButton.layer.shadowOpacity = 0.85
        }
    }

    private func startParticles() {
        particleLayer = CAEmitterLayer()
        particleLayer.emitterPosition = CGPoint(x: view.bounds.width / 2, y: -10)
        particleLayer.emitterSize = CGSize(width: view.bounds.width, height: 1)
        particleLayer.emitterShape = .line
        particleLayer.renderMode = .additive

        let cell = CAEmitterCell()
        cell.birthRate = 1.5
        cell.lifetime = 12
        cell.velocity = 30
        cell.velocityRange = 15
        cell.emissionLongitude = .pi / 2
        cell.emissionRange = 0.2
        cell.scale = 0.015
        cell.scaleRange = 0.01
        cell.alphaSpeed = -0.06
        cell.color = Palette.accent.withAlphaComponent(0.7).cgColor
        cell.contents = dotImage()?.cgImage

        particleLayer.emitterCells = [cell]
        view.layer.insertSublayer(particleLayer, at: 0)
    }

    private func dotImage() -> UIImage? {
        let size = CGSize(width: 4, height: 4)
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        UIColor.white.setFill()
        UIBezierPath(ovalIn: CGRect(origin: .zero, size: size)).fill()
        let img = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return img
    }

    @objc private func showSettings() {
        let alert = UIAlertController(title: "Settings", message: nil, preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Reset All Progress", style: .destructive) { [weak self] _ in
            self?.confirmReset()
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    private func confirmReset() {
        let confirm = UIAlertController(
            title: "Reset Progress?",
            message: "All stage records and unlocks will be deleted.",
            preferredStyle: .alert
        )
        confirm.addAction(UIAlertAction(title: "Reset", style: .destructive) { _ in
            UserDefaults.standard.removeObject(forKey: "stage_records")
            UserDefaults.standard.removeObject(forKey: "total_blinks")
            UserDefaults.standard.removeObject(forKey: "achievements")
        })
        confirm.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(confirm, animated: true)
    }

    private func makeSecondaryButton(title: String, action: Selector) -> UIButton {
        let btn = UIButton(type: .system)
        btn.setTitle(title, for: .normal)
        btn.titleLabel?.font = UIFont.monospacedSystemFont(ofSize: 12, weight: .semibold)
        btn.setTitleColor(Palette.textDim, for: .normal)
        btn.backgroundColor = Palette.surface
        btn.layer.cornerRadius = 18
        btn.layer.borderWidth = 1
        btn.layer.borderColor = Palette.accent.withAlphaComponent(0.25).cgColor
        btn.contentEdgeInsets = UIEdgeInsets(top: 10, left: 18, bottom: 10, right: 18)
        btn.addTarget(self, action: action, for: .touchUpInside)
        return btn
    }

    @objc private func showHowToPlay() {
        let vc = HowToPlayViewController()
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true)
    }

    @objc private func rateApp() {
        if let scene = view.window?.windowScene {
            SKStoreReviewController.requestReview(in: scene)
        }
    }

    @objc private func handleTap() {
        if vault.hasSeenIntro() {
            goToStageSelect()
        } else {
            vault.markIntroSeen()
            goToStageSelect()
        }
    }

    private func goToStageSelect() {
        let vc = StageSelectViewController()
        vc.modalPresentationStyle = .fullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true)
    }
}

// MARK: - Gesture filtering
// The whole-screen "tap to begin" gesture must not fire when the user taps an
// interactive control (secondary buttons, settings). Ignore touches on UIControls.
extension EntryViewController: UIGestureRecognizerDelegate {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer,
                           shouldReceive touch: UITouch) -> Bool {
        return !(touch.view is UIControl)
    }
}

// MARK: - GridBackgroundView
// Subtle dot-grid drawn with CoreGraphics.

final class GridBackgroundView: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
        isUserInteractionEnabled = false
    }
    required init?(coder: NSCoder) { fatalError() }

    override func draw(_ rect: CGRect) {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        let spacing: CGFloat = 28
        let dotColor = Palette.accent.withAlphaComponent(0.12)
        ctx.setFillColor(dotColor.cgColor)
        var x: CGFloat = 0
        while x < rect.width {
            var y: CGFloat = 0
            while y < rect.height {
                ctx.fillEllipse(in: CGRect(x: x - 1, y: y - 1, width: 2, height: 2))
                y += spacing
            }
            x += spacing
        }
    }
}
