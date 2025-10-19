import Foundation
import Combine

final class StudyTimerService: ObservableObject {
    static let shared = StudyTimerService()

    @Published private(set) var isRunning: Bool = false
    @Published private(set) var elapsedSeconds: TimeInterval = 0
    private var timerCancellable: AnyCancellable?
    private var startDate: Date?

    private init() {}

    func start() {
        guard !isRunning else { return }
        isRunning = true
        startDate = Date()
        timerCancellable = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                self.elapsedSeconds += 1
            }
    }

    func pause() {
        guard isRunning else { return }
        isRunning = false
        timerCancellable?.cancel()
        timerCancellable = nil
    }

    func stop() -> TimeInterval {
        timerCancellable?.cancel()
        timerCancellable = nil
        let total = elapsedSeconds
        elapsedSeconds = 0
        isRunning = false
        startDate = nil
        return total
    }

    func resume(from elapsed: TimeInterval) {
        elapsedSeconds = elapsed
        start()
    }
}
