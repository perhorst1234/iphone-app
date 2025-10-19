import Foundation
import Combine

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published private(set) var degrees: [Degree] = []
    @Published var selectedDegree: Degree?
    @Published private(set) var currentSessionElapsed: TimeInterval = 0
    @Published private(set) var totalToday: TimeInterval = 0
    @Published private(set) var nextSessionNote: String = ""
    @Published private(set) var previousNotes: [String] = []
    @Published private(set) var magisterAssignments: [MagisterHomework] = []
    @Published private(set) var isMagisterLoading: Bool = false

    let taskService: TaskService
    private let timerService: StudyTimerService
    private let notesService: NotesService
    private let magisterService: MagisterService
    private let streakService: StreakService
    private var cancellables = Set<AnyCancellable>()

    init(taskService: TaskService = TaskService(),
         timerService: StudyTimerService = .shared,
         notesService: NotesService = NotesService(),
         magisterService: MagisterService = MagisterService(),
         streakService: StreakService = StreakService()) {
        self.taskService = taskService
        self.timerService = timerService
        self.notesService = notesService
        self.magisterService = magisterService
        self.streakService = streakService

        timerService.$elapsedSeconds
            .receive(on: DispatchQueue.main)
            .assign(to: &$currentSessionElapsed)
    }

    var isTimerRunning: Bool {
        timerService.isRunning
    }

    var elapsedTimeString: String {
        currentSessionElapsed.formattedTime
    }

    var totalTodayString: String {
        totalToday.formattedTime
    }

    func loadInitialData() {
        nextSessionNote = notesService.currentNote
        previousNotes = notesService.history
        loadDegrees()
        streakService.resetIfNeeded()
        Task { await refreshMagisterIfLinked() }
    }

    func loadDegrees() {
        if degrees.isEmpty {
            degrees = [
                Degree(name: "Computer Science", weeklyGoalHours: 20, totalStudySeconds: 3_600 * 10),
                Degree(name: "Mathematics", weeklyGoalHours: 15, totalStudySeconds: 3_600 * 5)
            ]
        }
        if selectedDegree == nil {
            selectedDegree = degrees.first
        }
    }

    func selectDegree(_ degree: Degree) {
        selectedDegree = degree
    }

    func addDegree(name: String, weeklyGoal: Double) {
        let degree = Degree(name: name, weeklyGoalHours: weeklyGoal)
        degrees.append(degree)
        selectedDegree = degree
    }

    func toggleTimer() {
        timerService.isRunning ? timerService.pause() : timerService.start()
    }

    func stopTimer() {
        let duration = timerService.stop()
        registerSession(duration: duration)
    }

    func logManualSession(duration: TimeInterval = 3600) {
        registerSession(duration: duration)
    }

    private func registerSession(duration: TimeInterval) {
        guard let degree = selectedDegree else { return }
        if let index = degrees.firstIndex(of: degree) {
            degrees[index].totalStudySeconds += duration
            selectedDegree = degrees[index]
        }
        totalToday += duration
        streakService.markToday()
        NotificationService.shared.scheduleNotification(title: "Great job!", body: "Session complete", date: Date().addingTimeInterval(1))
    }

    func totalTimeString(for degree: Degree) -> String {
        degree.totalStudySeconds.formattedTime
    }

    func saveNote(_ note: String) {
        notesService.save(note: note)
        nextSessionNote = note
        previousNotes = notesService.history
    }

    func refreshMagister() {
        Task { await refreshMagisterIfLinked(force: true) }
    }

    private func refreshMagisterIfLinked(force: Bool = false) async {
        guard magisterService.isLinked || force else { return }
        isMagisterLoading = true
        defer { isMagisterLoading = false }
        do {
            magisterAssignments = try await magisterService.fetchHomework()
        } catch {
            print("Failed to fetch homework: \(error)")
        }
    }

    var isMagisterLinked: Bool {
        magisterService.isLinked
    }

    func presentMagisterLink() {
        // Placeholder for UI, e.g. present login view controller via UIViewControllerRepresentable
        Task {
            try? await magisterService.linkAccount(username: "demo", password: "demo")
            await refreshMagisterIfLinked(force: true)
        }
    }

    func unlinkMagister() {
        magisterService.unlink()
        magisterAssignments = []
    }
}

private extension TimeInterval {
    var formattedTime: String {
        let hours = Int(self) / 3600
        let minutes = (Int(self) % 3600) / 60
        let seconds = Int(self) % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
}
