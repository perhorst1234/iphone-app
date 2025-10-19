import Foundation

@MainActor
final class AgendaViewModel: ObservableObject {
    @Published private(set) var studySessions: [AgendaEvent] = []
    @Published private(set) var googleEvents: [AgendaEvent] = []
    @Published var newSessionStart: Date = Date()
    @Published var newSessionEnd: Date = Date().addingTimeInterval(3600)
    @Published var newSessionTitle: String = "Study Session"
    @Published var autoImportGoogle: Bool = true

    private let agendaService: AgendaService

    init(agendaService: AgendaService = AgendaService()) {
        self.agendaService = agendaService
        refresh()
    }

    func refresh() {
        let storedEvents = agendaService.loadEvents()
        studySessions = storedEvents.filter { $0.isStudySession }
        googleEvents = storedEvents.filter { !$0.isStudySession }
    }

    func addStudySession() {
        let event = AgendaEvent(title: newSessionTitle, startDate: newSessionStart, endDate: newSessionEnd, location: nil, isStudySession: true)
        studySessions.append(event)
        save()
        scheduleFocusNotifications()
    }

    func deleteStudySession(at offsets: IndexSet) {
        studySessions.remove(atOffsets: offsets)
        save()
    }

    func importGoogleCalendar(from urlString: String) async {
        guard let url = URL(string: urlString) else { return }
        do {
            googleEvents = try await agendaService.importICS(from: url)
            save()
        } catch {
            print("Failed to import calendar: \(error)")
        }
    }

    func refreshGoogleCalendar() async {
        do {
            googleEvents = try await agendaService.fetchGoogleCalendarEvents()
            save()
        } catch {
            print("Failed to fetch Google events: \(error)")
        }
    }

    func scheduleFocusNotifications() {
        studySessions.forEach { agendaService.scheduleNotification(for: $0) }
    }

    private func save() {
        let events = studySessions + googleEvents
        agendaService.save(events: events)
    }
}
