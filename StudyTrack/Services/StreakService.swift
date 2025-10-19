import Foundation

final class StreakService {
    static let streakDidChangeNotification = Notification.Name("StreakService.streakDidChange")

    private let streakKey = "currentStreak"
    private let bestKey = "bestStreak"
    private let completedDaysKey = "completedDays"
    private let lastStudyDateKey = "lastStudyDate"
    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    var currentStreak: Int {
        userDefaults.integer(forKey: streakKey)
    }

    var bestStreak: Int {
        userDefaults.integer(forKey: bestKey)
    }

    var completedDays: [String] {
        userDefaults.stringArray(forKey: completedDaysKey) ?? []
    }

    func markToday() {
        let today = Date().formatted(.dateTime.weekday(.wide))
        var days = Set(completedDays)
        days.insert(today)
        userDefaults.set(Array(days), forKey: completedDaysKey)

        var streak = currentStreak + 1
        userDefaults.set(streak, forKey: streakKey)
        userDefaults.set(max(bestStreak, streak), forKey: bestKey)
        userDefaults.set(Date(), forKey: lastStudyDateKey)
        NotificationCenter.default.post(name: Self.streakDidChangeNotification, object: nil)
    }

    func resetIfNeeded() {
        let calendar = Calendar.current
        let lastDate = userDefaults.object(forKey: lastStudyDateKey) as? Date ?? .distantPast
        let today = Date()
        if let diff = calendar.dateComponents([.day], from: lastDate, to: today).day, diff > 1 {
            userDefaults.set(0, forKey: streakKey)
            userDefaults.set([], forKey: completedDaysKey)
        }
        NotificationCenter.default.post(name: Self.streakDidChangeNotification, object: nil)
    }
}
