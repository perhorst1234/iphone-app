import Foundation
#if canImport(ManagedSettings)
import ManagedSettings
#endif
#if canImport(DeviceActivity)
import DeviceActivity
#endif
#if canImport(ActivityKit)
import ActivityKit
#endif

final class FocusModeService {
    static let shared = FocusModeService()

    private let defaults: UserDefaults
    private let blockedAppsKey = "blockedApps"

    private init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var blockedApps: [String] {
        defaults.stringArray(forKey: blockedAppsKey) ?? []
    }

    func setBlockedApps(_ apps: [String]) {
        defaults.set(apps, forKey: blockedAppsKey)
    }

    func enableFocusMode() {
        #if canImport(ManagedSettings)
        if #available(iOS 16.0, *) {
            ManagedSettingsStore().shield.applicationCategories = .specific([.games, .socialNetworking, .entertainment])
        }
        #endif
    }

    func disableFocusMode() {
        #if canImport(ManagedSettings)
        if #available(iOS 16.0, *) {
            let store = ManagedSettingsStore()
            store.shield.applicationCategories = nil
            store.shield.applications = nil
        }
        #endif
    }

    func updateLiveActivity(sessionTitle: String, elapsed: TimeInterval) {
        #if canImport(ActivityKit)
        let minutes = Int(elapsed / 60)
        let attributes = StudyLiveActivityAttributes(sessionTitle: sessionTitle)
        let contentState = StudyLiveActivityAttributes.ContentState(minutesElapsed: minutes)
        if let activity = Activity<StudyLiveActivityAttributes>.activities.first {
            Task { await activity.update(using: contentState) }
        } else {
            do {
                _ = try Activity<StudyLiveActivityAttributes>.request(attributes: attributes, contentState: contentState, pushType: nil)
            } catch {
                print("Failed to start live activity: \(error)")
            }
        }
        #endif
    }
}

#if canImport(ActivityKit)
struct StudyLiveActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var minutesElapsed: Int
    }

    var sessionTitle: String
}
#endif
