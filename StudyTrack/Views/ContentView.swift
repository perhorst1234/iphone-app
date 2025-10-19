import SwiftUI

struct ContentView: View {
    @ObservedObject var taskListViewModel: TaskListViewModel
    @EnvironmentObject private var dashboardViewModel: DashboardViewModel
    @EnvironmentObject private var focusModeViewModel: FocusModeViewModel
    @EnvironmentObject private var agendaViewModel: AgendaViewModel
    @EnvironmentObject private var streakViewModel: StreakViewModel

    var body: some View {
        TabView {
            NavigationView {
                DashboardView()
                    .navigationTitle("Dashboard")
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }

            NavigationView {
                TaskListView(viewModel: taskListViewModel)
                    .navigationTitle("Tasks")
            }
            .tabItem {
                Label("Tasks", systemImage: "checkmark.circle")
            }

            NavigationView {
                AgendaView()
                    .navigationTitle("Agenda")
            }
            .tabItem {
                Label("Agenda", systemImage: "calendar")
            }

            NavigationView {
                FocusModeView()
                    .navigationTitle("Focus")
            }
            .tabItem {
                Label("Focus", systemImage: "moon")
            }

            NavigationView {
                SettingsView()
                    .navigationTitle("Settings")
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape")
            }
        }
        .accentColor(.accentColor)
        .environmentObject(streakViewModel)
        .environmentObject(agendaViewModel)
        .environmentObject(focusModeViewModel)
        .environmentObject(dashboardViewModel)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView(taskListViewModel: TaskListViewModel(taskService: TaskService()))
            .environmentObject(DashboardViewModel())
            .environmentObject(FocusModeViewModel())
            .environmentObject(AgendaViewModel())
            .environmentObject(StreakViewModel())
    }
}
