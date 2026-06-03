import Foundation

// MARK: - Vault: local persistence, no singletons
// Each caller holds its own Vault instance; data is keyed by domain.

struct Vault {
    private let defaults = UserDefaults.standard

    // MARK: Records
    func saveRecord(_ record: StageRecord) {
        var all = loadAllRecords()
        all[record.stageId] = record
        if let data = try? JSONEncoder().encode(all) {
            defaults.set(data, forKey: "stage_records")
        }
    }

    func loadRecord(id: Int) -> StageRecord? {
        loadAllRecords()[id]
    }

    func loadAllRecords() -> [Int: StageRecord] {
        guard let data = defaults.data(forKey: "stage_records"),
              let dict = try? JSONDecoder().decode([Int: StageRecord].self, from: data)
        else { return [:] }
        return dict
    }

    // MARK: Progress
    func totalBlinks() -> Int {
        defaults.integer(forKey: "total_blinks")
    }

    func addBlinks(_ n: Int) {
        defaults.set(totalBlinks() + n, forKey: "total_blinks")
    }

    func hasSeenIntro() -> Bool {
        defaults.bool(forKey: "seen_intro")
    }

    func markIntroSeen() {
        defaults.set(true, forKey: "seen_intro")
    }

    // MARK: Achievements
    func unlockedAchievements() -> Set<String> {
        let arr = defaults.stringArray(forKey: "achievements") ?? []
        return Set(arr)
    }

    func unlock(achievement: String) {
        var set = unlockedAchievements()
        guard !set.contains(achievement) else { return }
        set.insert(achievement)
        defaults.set(Array(set), forKey: "achievements")
    }
}