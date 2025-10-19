import Foundation

struct StudySession: Identifiable, Codable {
    let id: UUID
    var degreeID: UUID?
    var startDate: Date
    var endDate: Date
    var notes: String?

    init(id: UUID = UUID(), degreeID: UUID?, startDate: Date, endDate: Date, notes: String? = nil) {
        self.id = id
        self.degreeID = degreeID
        self.startDate = startDate
        self.endDate = endDate
        self.notes = notes
    }

    var duration: TimeInterval {
        endDate.timeIntervalSince(startDate)
    }
}
