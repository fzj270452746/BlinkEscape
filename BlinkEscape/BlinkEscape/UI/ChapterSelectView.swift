import UIKit

// MARK: - ChapterSelectView

final class ChapterSelectView: UIView {
    var onStageSelected: ((StageBlueprint) -> Void)?
    var onBack: (() -> Void)?

    private let vault = Vault()
    private let stages: [StageBlueprint]
    private var collectionView: UICollectionView!
    private var progressLabel: UILabel!
    private var progressBar: ProgressBarView!

    init(stages: [StageBlueprint]) {
        self.stages = stages
        super.init(frame: .zero)
        backgroundColor = Palette.bg
        buildLayout()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func buildLayout() {
        let header = UIView()
        header.translatesAutoresizingMaskIntoConstraints = false
        addSubview(header)

        let backButton = UIButton(type: .system)
        backButton.setTitle("‹ HOME", for: .normal)
        backButton.titleLabel?.font = Fonts.mono(11, weight: .bold)
        backButton.setTitleColor(Palette.textDim, for: .normal)
        backButton.contentHorizontalAlignment = .left
        backButton.addTarget(self, action: #selector(handleBack), for: .touchUpInside)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(backButton)

        let titleLabel = UILabel()
        titleLabel.text = "BLINK ESCAPE"
        titleLabel.font = Fonts.mono(20, weight: .bold)
        titleLabel.textColor = Palette.accent
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(titleLabel)

        let subtitleLabel = UILabel()
        subtitleLabel.text = "SELECT STAGE"
        subtitleLabel.font = Fonts.mono(10)
        subtitleLabel.textColor = Palette.textDim
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(subtitleLabel)

        progressLabel = UILabel()
        progressLabel.font = Fonts.mono(10)
        progressLabel.textColor = Palette.accent.withAlphaComponent(0.7)
        progressLabel.textAlignment = .right
        progressLabel.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(progressLabel)

        progressBar = ProgressBarView()
        progressBar.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(progressBar)

        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 16, left: 20, bottom: 24, right: 20)

        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.register(StageCell.self, forCellWithReuseIdentifier: "StageCell")
        collectionView.register(ChapterHeader.self,
                                forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
                                withReuseIdentifier: "ChapterHeader")
        collectionView.dataSource = self
        collectionView.delegate = self
        addSubview(collectionView)

        NSLayoutConstraint.activate([
            header.leadingAnchor.constraint(equalTo: leadingAnchor),
            header.trailingAnchor.constraint(equalTo: trailingAnchor),
            header.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            header.heightAnchor.constraint(equalToConstant: 104),

            backButton.leadingAnchor.constraint(equalTo: header.leadingAnchor, constant: 20),
            backButton.topAnchor.constraint(equalTo: header.topAnchor, constant: 8),
            backButton.heightAnchor.constraint(equalToConstant: 28),

            titleLabel.leadingAnchor.constraint(equalTo: header.leadingAnchor, constant: 20),
            titleLabel.topAnchor.constraint(equalTo: backButton.bottomAnchor, constant: 6),

            subtitleLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),

            progressLabel.trailingAnchor.constraint(equalTo: header.trailingAnchor, constant: -20),
            progressLabel.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),

            progressBar.leadingAnchor.constraint(equalTo: header.leadingAnchor, constant: 20),
            progressBar.trailingAnchor.constraint(equalTo: header.trailingAnchor, constant: -20),
            progressBar.bottomAnchor.constraint(equalTo: header.bottomAnchor, constant: -8),
            progressBar.heightAnchor.constraint(equalToConstant: 3),

            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            collectionView.topAnchor.constraint(equalTo: header.bottomAnchor),
            collectionView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
        ])
    }

    func reload() {
        updateProgress()
        collectionView.reloadData()
    }

    @objc private func handleBack() {
        onBack?()
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        updateProgress()
    }

    private func updateProgress() {
        let records = vault.loadAllRecords()
        let completed = stages.filter { records[$0.id]?.completed == true }.count
        let total = stages.count
        progressLabel.text = "\(completed)/\(total)"
        progressBar.setProgress(CGFloat(completed) / CGFloat(total))
    }

    private var chapters: [[StageBlueprint]] {
        Dictionary(grouping: stages, by: { $0.chapter })
            .sorted { $0.key < $1.key }
            .map { $0.value.sorted { $0.id < $1.id } }
    }
}

// MARK: - UICollectionViewDataSource

extension ChapterSelectView: UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        chapters.count
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        chapters[section].count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "StageCell", for: indexPath) as! StageCell
        let bp = chapters[indexPath.section][indexPath.item]
        let record = vault.loadRecord(id: bp.id)
        let unlocked = bp.id == 1 || vault.loadRecord(id: bp.id - 1)?.completed == true
        cell.configure(blueprint: bp, record: record, unlocked: unlocked)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView,
                        viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {
        let header = collectionView.dequeueReusableSupplementaryView(
            ofKind: kind, withReuseIdentifier: "ChapterHeader", for: indexPath) as! ChapterHeader
        let chapterNum = chapters[indexPath.section].first?.chapter ?? 0
        let chapterNames = ["", "LEARN TO BLINK", "TIME TRAPS", "SPACE TRAPS", "MULTI-REALITY", "DARK MAZE", "VOID PROTOCOL", "TEMPORAL DRIFT"]
        let stagesInChapter = chapters[indexPath.section]
        let completedCount = stagesInChapter.filter { vault.loadRecord(id: $0.id)?.completed == true }.count
        header.configure(number: chapterNum,
                         name: chapterNames[safe: chapterNum] ?? "",
                         completed: completedCount,
                         total: stagesInChapter.count)
        return header
    }
}

// MARK: - UICollectionViewDelegateFlowLayout

extension ChapterSelectView: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let inset: CGFloat = 20
        let spacing: CGFloat = 12
        let cols: CGFloat = 3
        let w = (collectionView.bounds.width - inset * 2 - spacing * (cols - 1)) / cols
        return CGSize(width: w, height: w * 1.1)
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        referenceSizeForHeaderInSection section: Int) -> CGSize {
        CGSize(width: collectionView.bounds.width, height: 44)
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let bp = chapters[indexPath.section][indexPath.item]
        let unlocked = bp.id == 1 || vault.loadRecord(id: bp.id - 1)?.completed == true
        guard unlocked else {
            collectionView.cellForItem(at: indexPath)?.shake()
            return
        }
        onStageSelected?(bp)
    }
}

// MARK: - StageCell

final class StageCell: UICollectionViewCell {
    private let numLabel = UILabel()
    private let titleLabel = UILabel()
    private let gradeLabel = UILabel()
    private let diffDot = UIView()
    private let lockIcon = UILabel()
    private let border = CALayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.backgroundColor = Palette.surface
        contentView.layer.cornerRadius = 8
        contentView.layer.masksToBounds = true

        border.borderWidth = 1
        border.borderColor = Palette.accent.withAlphaComponent(0.28).cgColor
        border.cornerRadius = 8
        contentView.layer.addSublayer(border)

        numLabel.font = Fonts.mono(22, weight: .bold)
        numLabel.textColor = Palette.accent
        numLabel.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.font = Fonts.mono(9)
        titleLabel.textColor = Palette.textDim
        titleLabel.numberOfLines = 2
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        gradeLabel.font = Fonts.mono(13, weight: .bold)
        gradeLabel.translatesAutoresizingMaskIntoConstraints = false

        diffDot.layer.cornerRadius = 3
        diffDot.translatesAutoresizingMaskIntoConstraints = false

        lockIcon.text = "⌀"
        lockIcon.font = UIFont.systemFont(ofSize: 20)
        lockIcon.textColor = Palette.surface
        lockIcon.translatesAutoresizingMaskIntoConstraints = false
        lockIcon.isHidden = true

        contentView.addSubview(numLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(gradeLabel)
        contentView.addSubview(diffDot)
        contentView.addSubview(lockIcon)

        NSLayoutConstraint.activate([
            numLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            numLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),

            diffDot.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            diffDot.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
            diffDot.widthAnchor.constraint(equalToConstant: 6),
            diffDot.heightAnchor.constraint(equalToConstant: 6),

            titleLabel.leadingAnchor.constraint(equalTo: diffDot.trailingAnchor, constant: 5),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -6),
            titleLabel.centerYAnchor.constraint(equalTo: diffDot.centerYAnchor),

            gradeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            gradeLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),

            lockIcon.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            lockIcon.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        border.frame = contentView.bounds
    }

    func configure(blueprint: StageBlueprint, record: StageRecord?, unlocked: Bool) {
        numLabel.text = String(format: "%02d", blueprint.id)
        titleLabel.text = blueprint.title.uppercased()
        diffDot.backgroundColor = diffColor(blueprint.difficulty)

        if !unlocked {
            numLabel.textColor = Palette.textDim.withAlphaComponent(0.5)
            titleLabel.textColor = Palette.textDim.withAlphaComponent(0.4)
            diffDot.alpha = 0.3
            lockIcon.isHidden = false
            gradeLabel.text = ""
            contentView.alpha = 0.5
        } else {
            lockIcon.isHidden = true
            diffDot.alpha = 1
            contentView.alpha = 1
            numLabel.textColor = Palette.accent
            titleLabel.textColor = Palette.textDim
            if let grade = record?.grade {
                gradeLabel.text = grade.rawValue
                gradeLabel.textColor = gradeColor(grade)
            } else {
                gradeLabel.text = ""
            }
        }
    }

    private func gradeColor(_ grade: Grade) -> UIColor {
        switch grade {
        case .sss: return Palette.gold
        case .ss:  return UIColor(hex: "#E8EAF0")
        case .s:   return Palette.accent
        case .a:   return UIColor(hex: "#4ADE80")
        case .b:   return UIColor(hex: "#94A3B8")
        }
    }

    private func diffColor(_ diff: Difficulty) -> UIColor {
        switch diff {
        case .easy:    return Palette.diffEasy
        case .medium:  return Palette.diffMedium
        case .hard:    return Palette.diffHard
        case .extreme: return Palette.diffExtreme
        }
    }
}

// MARK: - ChapterHeader

final class ChapterHeader: UICollectionReusableView {
    private let label = UILabel()
    private let countLabel = UILabel()
    private let line = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        label.font = Fonts.mono(10)
        label.textColor = Palette.accent.withAlphaComponent(0.65)
        label.translatesAutoresizingMaskIntoConstraints = false

        countLabel.font = Fonts.mono(9)
        countLabel.textColor = Palette.textDim
        countLabel.translatesAutoresizingMaskIntoConstraints = false

        line.backgroundColor = Palette.accent.withAlphaComponent(0.18)
        line.translatesAutoresizingMaskIntoConstraints = false

        addSubview(label)
        addSubview(countLabel)
        addSubview(line)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            label.centerYAnchor.constraint(equalTo: centerYAnchor),
            countLabel.leadingAnchor.constraint(equalTo: label.trailingAnchor, constant: 8),
            countLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            line.leadingAnchor.constraint(equalTo: countLabel.trailingAnchor, constant: 8),
            line.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            line.centerYAnchor.constraint(equalTo: centerYAnchor),
            line.heightAnchor.constraint(equalToConstant: 1),
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    func configure(number: Int, name: String, completed: Int, total: Int) {
        label.text = "CH.\(number)  \(name)"
        countLabel.text = "\(completed)/\(total)"
    }
}

// MARK: - ProgressBarView

final class ProgressBarView: UIView {
    private let fill = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = Palette.accent.withAlphaComponent(0.15)
        layer.cornerRadius = 1.5
        fill.backgroundColor = Palette.accent
        fill.layer.cornerRadius = 1.5
        addSubview(fill)
    }

    required init?(coder: NSCoder) { fatalError() }

    func setProgress(_ p: CGFloat) {
        setNeedsLayout()
        layoutIfNeeded()
        UIView.animate(withDuration: 0.4) {
            self.fill.frame = CGRect(x: 0, y: 0, width: self.bounds.width * min(1, max(0, p)), height: self.bounds.height)
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        fill.frame = CGRect(x: 0, y: 0, width: 0, height: bounds.height)
    }
}

// MARK: - Helpers

private extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

private extension UIView {
    func shake() {
        let anim = CAKeyframeAnimation(keyPath: "transform.translation.x")
        anim.values = [-6, 6, -4, 4, -2, 2, 0]
        anim.duration = 0.35
        layer.add(anim, forKey: "shake")
    }
}
