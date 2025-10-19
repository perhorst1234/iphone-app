import SwiftUI

struct FocusModeView: View {
    @EnvironmentObject private var viewModel: FocusModeViewModel

    var body: some View {
        Form {
            Section(header: Text("Distraction control")) {
                Toggle("Enable focus mode", isOn: $viewModel.isFocusModeEnabled)
                    .onChange(of: viewModel.isFocusModeEnabled) { isEnabled in
                        viewModel.setFocusMode(enabled: isEnabled)
                    }

                if !viewModel.blockedApps.isEmpty {
                    NavigationLink("Manage blocked apps") {
                        BlockedAppsView()
                            .environmentObject(viewModel)
                    }
                } else {
                    Text("Add apps from Screen Time settings to manage distractions.")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
            }

            Section(header: Text("Focus automation")) {
                Toggle("Auto-enable during scheduled sessions", isOn: $viewModel.autoEnableDuringSessions)
                Toggle("Silence notifications", isOn: $viewModel.silenceNotifications)
                Stepper(value: $viewModel.sessionLengthLimit, in: 15...240, step: 15) {
                    Text("Session length limit: \(viewModel.sessionLengthLimit) minutes")
                }
            }

            Section(header: Text("Live activity")) {
                Toggle("Show live activity", isOn: $viewModel.isLiveActivityEnabled)
                    .onChange(of: viewModel.isLiveActivityEnabled) { isEnabled in
                        viewModel.handleLiveActivityToggle(isEnabled: isEnabled)
                    }
                Button("Preview live activity") {
                    viewModel.previewLiveActivity()
                }
                .disabled(!viewModel.isLiveActivityEnabled)
            }
        }
        .navigationTitle("Focus")
        .onAppear {
            viewModel.refresh()
        }
    }
}

private struct BlockedAppsView: View {
    @EnvironmentObject private var viewModel: FocusModeViewModel

    var body: some View {
        List {
            ForEach(viewModel.blockedApps, id: \.self) { bundleIdentifier in
                Text(bundleIdentifier)
            }
        }
        .navigationTitle("Blocked apps")
    }
}
