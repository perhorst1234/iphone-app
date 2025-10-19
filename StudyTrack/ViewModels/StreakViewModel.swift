import Foundation
import Combine

@MainActor
final class StreakViewModel: ObservableObject {
    @Published private(set) var currentStreak: Int = 0
    @Published private(set) var bestStreak: Int = 0
    @Published private(set) var completedDays: [String] = []
    let weekdays: [String] = Calendar.current.weekdaySymbols

    private let streakService: StreakService
    private var cancellable: AnyCancellable?

    init(streakService: StreakService = StreakService()) {
        self.streakService = streakService
        refreshStreaks()
        cancellable = NotificationCenter.default.publisher(for: StreakService.streakDidChangeNotification)
            .sink { [weak self] _ in
                self?.refreshStreaks()
            }
    }

    func refreshStreaks() {
        currentStreak = streakService.currentStreak
        bestStreak = streakService.bestStreak
        completedDays = streakService.completedDays
    }
}
