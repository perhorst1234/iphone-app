import Foundation

struct TaskItem: Identifiable, Codable {
    let id: UUID
    var title: String
    var dueDate: Date?
    var degreeID: UUID?
    var isCompleted: Bool

    init(id: UUID = UUID(), title: String, dueDate: Date? = nil, degreeID: UUID? = nil, isCompleted: Bool = false) {
        self.id = id
        self.title = title
        self.dueDate = dueDate
        self.degreeID = degreeID
        self.isCompleted = isCompleted
    }
}
