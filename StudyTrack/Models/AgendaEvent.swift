import Foundation

struct AgendaEvent: Identifiable, Codable {
    let id: UUID
    var title: String
    var startDate: Date
    var endDate: Date
    var location: String?
    var isStudySession: Bool

    init(id: UUID = UUID(), title: String, startDate: Date, endDate: Date, location: String? = nil, isStudySession: Bool = false) {
        self.id = id
        self.title = title
        self.startDate = startDate
        self.endDate = endDate
        self.location = location
        self.isStudySession = isStudySession
    }
}
