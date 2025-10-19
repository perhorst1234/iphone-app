import Foundation

@MainActor
final class TaskListViewModel: ObservableObject {
    @Published private(set) var tasks: [TaskItem] = []

    private let taskService: TaskService

    init(taskService: TaskService) {
        self.taskService = taskService
        refresh()
    }

    func refresh() {
        tasks = taskService.loadTasks()
    }

    func addTask(title: String, degree: Degree?, dueDate: Date?) {
        let newTask = TaskItem(title: title, dueDate: dueDate, degreeID: degree?.id)
        tasks.append(newTask)
        taskService.save(tasks: tasks)
    }

    func toggleTask(_ task: TaskItem) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[index].isCompleted.toggle()
        taskService.save(tasks: tasks)
    }

    func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
        taskService.save(tasks: tasks)
    }
}
