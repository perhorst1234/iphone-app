import SwiftUI

struct TaskListView: View {
    @ObservedObject var viewModel: TaskListViewModel
    @EnvironmentObject private var dashboardViewModel: DashboardViewModel
    @State private var newTaskTitle: String = ""
    @State private var selectedDegree: Degree?
    @State private var dueDate: Date = .init()

    var body: some View {
        VStack {
            Form {
                Section(header: Text("Add task")) {
                    TextField("Task title", text: $newTaskTitle)
                    Picker("Degree", selection: $selectedDegree) {
                        Text("None").tag(Degree?.none)
                        ForEach(dashboardViewModel.degrees) { degree in
                            Text(degree.name).tag(Degree?.some(degree))
                        }
                    }
                    DatePicker("Due", selection: $dueDate, displayedComponents: [.date, .hourAndMinute])
                    Button("Add") {
                        viewModel.addTask(title: newTaskTitle, degree: selectedDegree, dueDate: dueDate)
                        newTaskTitle = ""
                        selectedDegree = nil
                    }
                    .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }

                Section(header: Text("Upcoming")) {
                    if viewModel.tasks.isEmpty {
                        Text("No tasks yet")
                            .foregroundColor(.secondary)
                    } else {
                        ForEach(viewModel.tasks) { task in
                            Button {
                                viewModel.toggleTask(task)
                            } label: {
                                HStack {
                                    Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(task.isCompleted ? .green : .accentColor)
                                    VStack(alignment: .leading) {
                                        Text(task.title)
                                            .strikethrough(task.isCompleted)
                                        if let due = task.dueDate {
                                            Text(due, style: .date)
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    Spacer()
                                    if let degreeID = task.degreeID,
                                       let degree = dashboardViewModel.degrees.first(where: { $0.id == degreeID }) {
                                        Text(degree.name)
                                            .font(.caption)
                                            .padding(6)
                                            .background(Color.accentColor.opacity(0.15))
                                            .cornerRadius(8)
                                    }
                                }
                            }
                        }
                        .onDelete(perform: viewModel.deleteTask)
                    }
                }
            }
        }
        .onAppear {
            viewModel.refresh()
            selectedDegree = dashboardViewModel.selectedDegree
        }
    }
}

struct TaskListView_Previews: PreviewProvider {
    static var previews: some View {
        TaskListView(viewModel: TaskListViewModel(taskService: TaskService()))
            .environmentObject(DashboardViewModel())
    }
}
