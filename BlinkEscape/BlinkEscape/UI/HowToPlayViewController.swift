import UIKit

// MARK: - HowToPlayViewController
// Atmospheric, scrollable gameplay primer. Presented modally from the entry screen.
// Pure layout — no game state. Matches the entry screen's monospace/cyan styling.

final class HowToPlayViewController: UIViewController {

    private struct Rule {
        let glyph: String
        let title: String
        let body: String
    }

    private let rules: [Rule] = [
        Rule(glyph: "◎",
             title: "REACH THE EXIT",
             body: "Guide your light to the glowing teal gate to clear each stage."),
        Rule(glyph: "✛",
             title: "MOVE",
             body: "Tap the D-pad arrows, or swipe anywhere, to step one tile at a time."),
        Rule(glyph: "◠",
             title: "BLINK",
             body: "Hold the center of the board to close your eyes. Time fast-forwards while they're shut — one real second is ten in the world."),
        Rule(glyph: "↺",
             title: "THE WORLD ONLY MOVES WHEN YOU BLINK",
             body: "Walls phase, doors cycle, lasers pulse, blocks slide. Nothing changes while your eyes are open. Hold longer to push time further."),
        Rule(glyph: "⚠",
             title: "STAY ALIVE",
             body: "Don't open your eyes inside a live laser or a moving block. Each stage gives you a limited number of blinks — spend them well."),
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Palette.bg
        buildLayout()
    }

    override var prefersStatusBarHidden: Bool { true }
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }

    private func buildLayout() {
        let scroll = UIScrollView()
        scroll.alwaysBounceVertical = true
        scroll.showsVerticalScrollIndicator = false
        scroll.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 22
        stack.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(stack)

        // Heading
        let heading = UILabel()
        heading.text = "HOW TO PLAY"
        heading.font = UIFont.monospacedSystemFont(ofSize: 28, weight: .bold)
        heading.textColor = Palette.accent
        heading.numberOfLines = 1
        stack.addArrangedSubview(heading)

        let sub = UILabel()
        sub.text = "CLOSE YOUR EYES. LET THE WORLD CHANGE."
        sub.font = UIFont.monospacedSystemFont(ofSize: 11, weight: .regular)
        sub.textColor = Palette.textDim
        sub.numberOfLines = 0
        stack.addArrangedSubview(sub)
        stack.setCustomSpacing(34, after: sub)

        // Rule cards
        for rule in rules {
            stack.addArrangedSubview(makeCard(rule))
        }

        // Close button
        let closeBtn = UIButton(type: .system)
        closeBtn.setTitle("GOT IT", for: .normal)
        closeBtn.titleLabel?.font = UIFont.monospacedSystemFont(ofSize: 16, weight: .bold)
        closeBtn.setTitleColor(Palette.accent, for: .normal)
        closeBtn.backgroundColor = Palette.accent.withAlphaComponent(0.12)
        closeBtn.layer.cornerRadius = 26
        closeBtn.layer.borderWidth = 1.5
        closeBtn.layer.borderColor = Palette.accent.cgColor
        closeBtn.addTarget(self, action: #selector(close), for: .touchUpInside)
        closeBtn.translatesAutoresizingMaskIntoConstraints = false
        closeBtn.heightAnchor.constraint(equalToConstant: 52).isActive = true
        stack.setCustomSpacing(34, after: rules.isEmpty ? heading : stack.arrangedSubviews.last!)
        stack.addArrangedSubview(closeBtn)

        NSLayoutConstraint.activate([
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 28),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -40),
            stack.leadingAnchor.constraint(equalTo: scroll.frameLayoutGuide.leadingAnchor, constant: 28),
            stack.trailingAnchor.constraint(equalTo: scroll.frameLayoutGuide.trailingAnchor, constant: -28),
        ])
    }

    private func makeCard(_ rule: Rule) -> UIView {
        let card = UIView()
        card.backgroundColor = Palette.surface
        card.layer.cornerRadius = 14
        card.layer.borderWidth = 1
        card.layer.borderColor = Palette.accent.withAlphaComponent(0.18).cgColor

        let glyph = UILabel()
        glyph.text = rule.glyph
        glyph.font = UIFont.monospacedSystemFont(ofSize: 26, weight: .bold)
        glyph.textColor = Palette.accent
        glyph.textAlignment = .center
        glyph.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(glyph)

        let title = UILabel()
        title.text = rule.title
        title.font = UIFont.monospacedSystemFont(ofSize: 14, weight: .bold)
        title.textColor = Palette.text
        title.numberOfLines = 0
        title.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(title)

        let body = UILabel()
        body.text = rule.body
        body.font = UIFont.monospacedSystemFont(ofSize: 12, weight: .regular)
        body.textColor = Palette.textDim
        body.numberOfLines = 0
        body.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(body)

        NSLayoutConstraint.activate([
            glyph.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            glyph.topAnchor.constraint(equalTo: card.topAnchor, constant: 18),
            glyph.widthAnchor.constraint(equalToConstant: 30),

            title.leadingAnchor.constraint(equalTo: glyph.trailingAnchor, constant: 14),
            title.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            title.topAnchor.constraint(equalTo: card.topAnchor, constant: 18),

            body.leadingAnchor.constraint(equalTo: title.leadingAnchor),
            body.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            body.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 8),
            body.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -18),
        ])
        return card
    }

    @objc private func close() {
        dismiss(animated: true)
    }
}
