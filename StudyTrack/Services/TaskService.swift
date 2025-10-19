import Foundation

final class TaskService {
    private let storageKey = "taskItems"
    private let decoder = JSONDecoder()
    private let encoder = JSONEncoder()
    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func loadTasks() -> [TaskItem] {
        guard let data = userDefaults.data(forKey: storageKey), let tasks = try? decoder.decode([TaskItem].self, from: data) else {
            return []
        }
        return tasks
    }

    func save(tasks: [TaskItem]) {
        guard let data = try? encoder.encode(tasks) else { return }
        userDefaults.set(data, forKey: storageKey)
    }
}
