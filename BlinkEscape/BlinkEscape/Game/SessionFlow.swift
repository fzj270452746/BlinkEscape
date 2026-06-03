import Foundation

// MARK: - SessionFlow
// Tracks the live session: time, blinks, errors, score.
// Drives the game loop tick via a CADisplayLink-style timer.

final class SessionFlow {
    let blueprint: StageBlueprint
    private(set) var elapsed: Double = 0
    private(set) var blinkCount: Int = 0
    private(set) var errorCount: Int = 0
    private(set) var collectedCount: Int = 0
    private(set) var isRunning = false
    private(set) var isComplete = false

    private var timer: Timer?
    private var blinkStart: Date?

    var onTick: ((Double) -> Void)?       // elapsed time
    var onBlinkCountChanged: ((Int) -> Void)?
    var onComplete: ((SessionResult) -> Void)?

    init(blueprint: StageBlueprint) {
        self.blueprint = blueprint
    }

    func start() {
        guard !isRunning else { return }
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }

    func resume() {
        guard !isRunning, !isComplete else { return }
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    private func tick() {
        guard isRunning else { return }
        elapsed += 0.05
        onTick?(elapsed)
    }

    // MARK: - Events from BoardRuntime

    func recordBlink() {
        blinkCount += 1
        onBlinkCountChanged?(blinkCount)
    }

    func recordError() {
        errorCount += 1
    }

    func recordCollected() {
        collectedCount += 1
    }

    func complete(totalCollectibles: Int) {
        guard !isComplete else { return }
        isComplete = true
        pause()
        let grade = Grade.compute(
            time: elapsed,
            blinks: blinkCount,
            blinkLimit: blueprint.blinkLimit,
            collected: collectedCount,
            totalCollectibles: totalCollectibles,
            errors: errorCount
        )
        let result = SessionResult(
            stageId: blueprint.id,
            time: elapsed,
            blinks: blinkCount,
            collected: collectedCount,
            totalCollectibles: totalCollectibles,
            errors: errorCount,
            grade: grade
        )
        onComplete?(result)
    }

    var blinkLimitReached: Bool { blinkCount >= blueprint.blinkLimit }
    var remainingBlinks: Int { max(0, blueprint.blinkLimit - blinkCount) }
}

struct SessionResult {
    let stageId: Int
    let time: Double
    let blinks: Int
    let collected: Int
    let totalCollectibles: Int
    let errors: Int
    let grade: Grade
}