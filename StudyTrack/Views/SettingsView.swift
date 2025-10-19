import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var dashboardViewModel: DashboardViewModel
    @EnvironmentObject private var agendaViewModel: AgendaViewModel
    @EnvironmentObject private var focusModeViewModel: FocusModeViewModel

    var body: some View {
        Form {
            Section(header: Text("Magister")) {
                if dashboardViewModel.isMagisterLinked {
                    Button("Unlink") {
                        dashboardViewModel.unlinkMagister()
                    }
                } else {
                    Button("Link account") {
                        dashboardViewModel.presentMagisterLink()
                    }
                }
                Text("Status: \(dashboardViewModel.isMagisterLinked ? "Connected" : "Not linked")")
                    .foregroundColor(.secondary)
            }

            Section(header: Text("Calendar")) {
                Button("Refresh Google Calendar") {
                    Task { await agendaViewModel.refreshGoogleCalendar() }
                }
                Toggle("Auto import", isOn: $agendaViewModel.autoImportGoogle)
            }

            Section(header: Text("Focus")) {
                Toggle("Enable Live Activity", isOn: $focusModeViewModel.isLiveActivityEnabled)
                    .onChange(of: focusModeViewModel.isLiveActivityEnabled) { value in
                        focusModeViewModel.handleLiveActivityToggle(isEnabled: value)
                    }
            }
        }
        .navigationTitle("Settings")
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environmentObject(DashboardViewModel())
            .environmentObject(AgendaViewModel())
            .environmentObject(FocusModeViewModel())
    }
}
