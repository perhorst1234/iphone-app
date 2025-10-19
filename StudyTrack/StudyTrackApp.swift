import SwiftUI

@main
struct StudyTrackApp: App {
    @StateObject private var dashboardViewModel: DashboardViewModel
    @StateObject private var focusModeViewModel = FocusModeViewModel()
    @StateObject private var agendaViewModel = AgendaViewModel()
    @StateObject private var streakViewModel = StreakViewModel()
    @StateObject private var taskListViewModel: TaskListViewModel

    init() {
        let taskService = TaskService()
        _dashboardViewModel = StateObject(wrappedValue: DashboardViewModel(taskService: taskService))
        _taskListViewModel = StateObject(wrappedValue: TaskListViewModel(taskService: taskService))
        NotificationService.shared.requestAuthorization()
    }

    var body: some Scene {
        WindowGroup {
            ContentView(taskListViewModel: taskListViewModel)
                .environmentObject(dashboardViewModel)
                .environmentObject(focusModeViewModel)
                .environmentObject(agendaViewModel)
                .environmentObject(streakViewModel)
        }
    }
}
