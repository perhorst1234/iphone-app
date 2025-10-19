import SwiftUI

struct MagisterHomeworkView: View {
    @EnvironmentObject private var viewModel: DashboardViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Magister homework")
                    .font(.headline)
                Spacer()
                Menu {
                    Button("Refresh", action: viewModel.refreshMagister)
                    Button("Link account", action: viewModel.presentMagisterLink)
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }

            if viewModel.isMagisterLoading {
                ProgressView()
                    .frame(maxWidth: .infinity)
            } else if viewModel.magisterAssignments.isEmpty {
                Text("No homework due. Enjoy your free time!")
                    .foregroundColor(.secondary)
            } else {
                ForEach(viewModel.magisterAssignments) { assignment in
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(assignment.title)
                                .font(.headline)
                            Text(assignment.course)
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text(assignment.dueDate, style: .date)
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        if assignment.completed {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                        }
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(12)
                }
            }
        }
        .padding()
        .background(.thinMaterial)
        .cornerRadius(16)
    }
}

struct MagisterHomeworkView_Previews: PreviewProvider {
    static var previews: some View {
        MagisterHomeworkView()
            .environmentObject(DashboardViewModel())
    }
}
