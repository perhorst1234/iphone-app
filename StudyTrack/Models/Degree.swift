import Foundation

struct Degree: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var weeklyGoalHours: Double
    var totalStudySeconds: TimeInterval

    init(id: UUID = UUID(), name: String, weeklyGoalHours: Double, totalStudySeconds: TimeInterval = 0) {
        self.id = id
        self.name = name
        self.weeklyGoalHours = weeklyGoalHours
        self.totalStudySeconds = totalStudySeconds
    }

    var progress: Double {
        guard weeklyGoalHours > 0 else { return 0 }
        let goalSeconds = weeklyGoalHours * 3600
        return min(totalStudySeconds / goalSeconds, 1.0)
    }
}
