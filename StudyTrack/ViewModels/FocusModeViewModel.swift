import Foundation

@MainActor
final class FocusModeViewModel: ObservableObject {
    @Published var isFocusModeEnabled: Bool = false
    @Published var blockedApps: [String] = []
    @Published var autoEnableDuringSessions: Bool = true
    @Published var silenceNotifications: Bool = true
    @Published var sessionLengthLimit: Int = 90
    @Published var isLiveActivityEnabled: Bool = false

    private let focusService: FocusModeService

    init(focusService: FocusModeService = .shared) {
        self.focusService = focusService
        refresh()
    }

    func refresh() {
        blockedApps = focusService.blockedApps
    }

    func setFocusMode(enabled: Bool) {
        isFocusModeEnabled = enabled
        if enabled {
            focusService.enableFocusMode()
        } else {
            focusService.disableFocusMode()
        }
    }

    func handleLiveActivityToggle(isEnabled: Bool) {
        isLiveActivityEnabled = isEnabled
        if !isEnabled {
            focusService.updateLiveActivity(sessionTitle: "", elapsed: 0)
        }
    }

    func previewLiveActivity() {
        focusService.updateLiveActivity(sessionTitle: "Focus session", elapsed: 25 * 60)
    }
}
