import Foundation
#if canImport(EventKit)
import EventKit
#endif

final class AgendaService {
    private let storageKey = "agendaEvents"
    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()
    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func loadEvents() -> [AgendaEvent] {
        guard let data = userDefaults.data(forKey: storageKey), let events = try? decoder.decode([AgendaEvent].self, from: data) else {
            return []
        }
        return events
    }

    func save(events: [AgendaEvent]) {
        guard let data = try? encoder.encode(events) else { return }
        userDefaults.set(data, forKey: storageKey)
    }

    func importICS(from url: URL) async throws -> [AgendaEvent] {
        let (data, _) = try await URLSession.shared.data(from: url)
        guard let fileContents = String(data: data, encoding: .utf8) else { return [] }
        return ICSParser().parseICS(fileContents)
    }

    func fetchGoogleCalendarEvents() async throws -> [AgendaEvent] {
        // Placeholder for Google Calendar integration using Google Calendar API + OAuth via AppAuth
        // In production this method would exchange tokens and query the Calendar API.
        try await Task.sleep(nanoseconds: 250_000_000)
        return []
    }

    func scheduleNotification(for event: AgendaEvent) {
        NotificationService.shared.scheduleNotification(title: event.title, body: "Study session soon", date: event.startDate.addingTimeInterval(-900))
    }
}

private struct ICSParser {
    func parseICS(_ contents: String) -> [AgendaEvent] {
        var events: [AgendaEvent] = []
        var currentTitle: String?
        var currentStart: Date?
        var currentEnd: Date?
        var currentLocation: String?

        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        for line in contents.split(separator: "\n") {
            if line.hasPrefix("SUMMARY:") {
                currentTitle = String(line.dropFirst(8))
            } else if line.hasPrefix("DTSTART:") {
                let dateString = String(line.dropFirst(8))
                currentStart = formatter.date(from: dateString)
            } else if line.hasPrefix("DTEND:") {
                let dateString = String(line.dropFirst(6))
                currentEnd = formatter.date(from: dateString)
            } else if line.hasPrefix("LOCATION:") {
                currentLocation = String(line.dropFirst(9))
            } else if line == "END:VEVENT" {
                if let title = currentTitle, let start = currentStart, let end = currentEnd {
                    let event = AgendaEvent(title: title, startDate: start, endDate: end, location: currentLocation, isStudySession: false)
                    events.append(event)
                }
                currentTitle = nil
                currentStart = nil
                currentEnd = nil
                currentLocation = nil
            }
        }

        return events
    }
}
