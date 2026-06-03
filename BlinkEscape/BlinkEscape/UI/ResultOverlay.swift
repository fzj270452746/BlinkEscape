import UIKit

// MARK: - ResultOverlay
// Custom result screen — not a standard alert or modal.
// Asymmetric layout with grade display, stats, and actions.

final class ResultOverlay: UIView {
    var onContinue: (() -> Void)?
    var onRetry: (() -> Void)?

    private let result: SessionResult
    private let blueprint: StageBlueprint

    init(result: SessionResult, blueprint: StageBlueprint) {
        self.result = result
        self.blueprint = blueprint
        super.init(frame: .zero)
        buildLayout()
        saveRecord()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func buildLayout() {
        backgroundColor = Palette.bg.withAlphaComponent(0.95)

        // Blur backdrop
        let blur = UIVisualEffectView(effect: UIBlurEffect(style: .dark))
        blur.translatesAutoresizingMaskIntoConstraints = false
        addSubview(blur)
        NSLayoutConstraint.activate([
            blur.leadingAnchor.constraint(equalTo: leadingAnchor),
            blur.trailingAnchor.constraint(equalTo: trailingAnchor),
            blur.topAnchor.constraint(equalTo: topAnchor),
            blur.bottomAnchor.constraint(equalTo: bottomAnchor),
        ])

        // Card
        let card = UIView()
        card.backgroundColor = Palette.surface
        card.layer.cornerRadius = 16
        card.layer.borderWidth = 1
        card.layer.borderColor = Palette.accent.withAlphaComponent(0.3).cgColor
        card.translatesAutoresizingMaskIntoConstraints = false
        addSubview(card)
        NSLayoutConstraint.activate([
            card.centerXAnchor.constraint(equalTo: centerXAnchor),
            card.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -20),
            card.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.82),
        ])

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 0
        stack.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -24),
            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 28),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -24),
        ])

        // Stage name
        let stageLabel = makeLabel(blueprint.title.uppercased(), size: 11, color: Palette.accent.withAlphaComponent(0.7), weight: .regular)
        stageLabel.letterSpacing(2)
        stack.addArrangedSubview(stageLabel)
        stack.setCustomSpacing(16, after: stageLabel)

        // Grade
        let gradeLabel = makeLabel(result.grade.rawValue, size: 64, color: gradeColor(result.grade), weight: .bold)
        gradeLabel.textAlignment = .center
        stack.addArrangedSubview(gradeLabel)
        stack.setCustomSpacing(20, after: gradeLabel)

        // Divider
        let div = divider()
        stack.addArrangedSubview(div)
        stack.setCustomSpacing(20, after: div)

        // Stats
        let statsStack = UIStackView()
        statsStack.axis = .vertical
        statsStack.spacing = 10
        statsStack.addArrangedSubview(statRow("TIME", formatTime(result.time)))
        statsStack.addArrangedSubview(statRow("BLINKS", "\(result.blinks) / \(blueprint.blinkLimit)"))
        statsStack.addArrangedSubview(statRow("COLLECTED", "\(result.collected) / \(result.totalCollectibles)"))
        stack.addArrangedSubview(statsStack)
        stack.setCustomSpacing(28, after: statsStack)

        // Buttons
        let btnStack = UIStackView()
        btnStack.axis = .horizontal
        btnStack.spacing = 12
        btnStack.distribution = .fillEqually

        let retryBtn = makeButton("RETRY", filled: false)
        retryBtn.addTarget(self, action: #selector(retryTapped), for: .touchUpInside)
        let continueBtn = makeButton("CONTINUE", filled: true)
        continueBtn.addTarget(self, action: #selector(continueTapped), for: .touchUpInside)

        btnStack.addArrangedSubview(retryBtn)
        btnStack.addArrangedSubview(continueBtn)
        stack.addArrangedSubview(btnStack)

        // Animate grade in
        gradeLabel.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        gradeLabel.alpha = 0
        UIView.animate(withDuration: 0.5, delay: 0.15, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8) {
            gradeLabel.transform = .identity
            gradeLabel.alpha = 1
        }
    }

    private func gradeColor(_ grade: Grade) -> UIColor {
        switch grade {
        case .sss: return Palette.gold
        case .ss:  return Palette.text
        case .s:   return Palette.accent
        case .a:   return UIColor(hex: "#4ADE80")
        case .b:   return UIColor(hex: "#94A3B8")
        }
    }

    private func statRow(_ label: String, _ value: String) -> UIView {
        let row = UIStackView()
        row.axis = .horizontal
        let l = makeLabel(label, size: 11, color: Palette.textDim, weight: .regular)
        l.letterSpacing(1.5)
        let v = makeLabel(value, size: 15, color: Palette.text, weight: .medium)
        v.textAlignment = .right
        row.addArrangedSubview(l)
        row.addArrangedSubview(v)
        return row
    }

    private func makeLabel(_ text: String, size: CGFloat, color: UIColor, weight: UIFont.Weight) -> UILabel {
        let l = UILabel()
        l.text = text
        l.font = UIFont.monospacedSystemFont(ofSize: size, weight: weight)
        l.textColor = color
        return l
    }

    private func makeButton(_ title: String, filled: Bool) -> UIButton {
        let btn = UIButton(type: .custom)
        btn.setTitle(title, for: .normal)
        btn.titleLabel?.font = UIFont.monospacedSystemFont(ofSize: 13, weight: .semibold)
        btn.layer.cornerRadius = 8
        btn.layer.borderWidth = 1
        if filled {
            btn.backgroundColor = Palette.accent.withAlphaComponent(0.2)
            btn.setTitleColor(Palette.accent, for: .normal)
            btn.layer.borderColor = Palette.accent.withAlphaComponent(0.6).cgColor
        } else {
            btn.backgroundColor = .clear
            btn.setTitleColor(Palette.textDim, for: .normal)
            btn.layer.borderColor = Palette.textDim.withAlphaComponent(0.5).cgColor
        }
        btn.heightAnchor.constraint(equalToConstant: 44).isActive = true
        return btn
    }

    private func divider() -> UIView {
        let v = UIView()
        v.backgroundColor = Palette.accent.withAlphaComponent(0.18)
        v.heightAnchor.constraint(equalToConstant: 1).isActive = true
        return v
    }

    private func formatTime(_ t: Double) -> String {
        let m = Int(t) / 60
        let s = Int(t) % 60
        return String(format: "%02d:%02d", m, s)
    }

    private func saveRecord() {
        let vault = Vault()
        let existing = vault.loadRecord(id: result.stageId)
        let isNewBest = existing == nil
            || result.time < (existing?.bestTime ?? .infinity)
            || result.grade > (existing?.grade ?? .b)
        let record = StageRecord(
            stageId: result.stageId,
            bestTime: min(result.time, existing?.bestTime ?? .infinity),
            bestBlinks: min(result.blinks, existing?.bestBlinks ?? .max),
            bestCollected: max(result.collected, existing?.bestCollected ?? 0),
            grade: max(result.grade, existing?.grade ?? .b),
            unlocked: true,
            completed: true
        )
        vault.saveRecord(record)
        vault.addBlinks(result.blinks)
        if isNewBest { showNewBestBadge() }
    }

    private func showNewBestBadge() {
        let badge = UILabel()
        badge.text = "NEW BEST"
        badge.font = Fonts.mono(10, weight: .bold)
        badge.textColor = Palette.gold
        badge.layer.borderColor = Palette.gold.withAlphaComponent(0.6).cgColor
        badge.layer.borderWidth = 1
        badge.layer.cornerRadius = 4
        badge.textAlignment = .center
        badge.translatesAutoresizingMaskIntoConstraints = false
        addSubview(badge)
        NSLayoutConstraint.activate([
            badge.centerXAnchor.constraint(equalTo: centerXAnchor),
            badge.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 20),
            badge.widthAnchor.constraint(equalToConstant: 80),
            badge.heightAnchor.constraint(equalToConstant: 24),
        ])
        badge.alpha = 0
        badge.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
        UIView.animate(withDuration: 0.4, delay: 0.6, usingSpringWithDamping: 0.6, initialSpringVelocity: 0) {
            badge.alpha = 1
            badge.transform = .identity
        }
    }

    @objc private func retryTapped() {
        onRetry?()
    }

    @objc private func continueTapped() {
        onContinue?()
    }
}

private extension UILabel {
    func letterSpacing(_ spacing: CGFloat) {
        guard let text else { return }
        let attr = NSMutableAttributedString(string: text)
        attr.addAttribute(.kern, value: spacing, range: NSRange(location: 0, length: text.count))
        attributedText = attr
    }
}