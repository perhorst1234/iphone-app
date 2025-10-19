import Foundation

struct MagisterHomework: Identifiable, Codable {
    let id: UUID
    var title: String
    var course: String
    var dueDate: Date
    var completed: Bool

    init(id: UUID = UUID(), title: String, course: String, dueDate: Date, completed: Bool = false) {
        self.id = id
        self.title = title
        self.course = course
        self.dueDate = dueDate
        self.completed = completed
    }
}
