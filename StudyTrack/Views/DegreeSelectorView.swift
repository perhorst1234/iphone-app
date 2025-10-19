import SwiftUI

struct DegreeSelectorView: View {
    @EnvironmentObject private var viewModel: DashboardViewModel
    @State private var showingAddDegreeSheet = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Degrees")
                    .font(.headline)
                Spacer()
                Button(action: { showingAddDegreeSheet = true }) {
                    Image(systemName: "plus")
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(viewModel.degrees) { degree in
                        Button(action: { viewModel.selectDegree(degree) }) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text(degree.name)
                                    .font(.headline)
                                Text("Total: \(viewModel.totalTimeString(for: degree))")
                                    .font(.caption)
                                ProgressView(value: degree.progress)
                                    .progressViewStyle(.linear)
                            }
                            .padding()
                            .frame(width: 180, alignment: .leading)
                            .background(viewModel.selectedDegree == degree ? Color.accentColor.opacity(0.2) : Color(.secondarySystemBackground))
                            .cornerRadius(12)
                        }
                    }
                }
            }
        }
        .padding()
        .background(.thinMaterial)
        .cornerRadius(16)
        .sheet(isPresented: $showingAddDegreeSheet) {
            AddDegreeView { name, goal in
                viewModel.addDegree(name: name, weeklyGoal: goal)
            }
        }
    }
}

private struct AddDegreeView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name: String = ""
    @State private var weeklyGoalHours: Double = 10
    let onSave: (String, Double) -> Void

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Details")) {
                    TextField("Degree name", text: $name)
                    Stepper(value: $weeklyGoalHours, in: 1...80, step: 1) {
                        Text("Weekly goal: \(Int(weeklyGoalHours)) h")
                    }
                }
            }
            .navigationTitle("New degree")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                        onSave(name, weeklyGoalHours)
                        dismiss()
                    }
                }
            }
        }
    }
}
