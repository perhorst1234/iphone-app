import SwiftUI

struct StudyTimerView: View {
    @EnvironmentObject private var viewModel: DashboardViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading) {
                    Text("Current Session")
                        .font(.headline)
                    Text(viewModel.selectedDegree?.name ?? "Select a degree")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()

                VStack(alignment: .trailing) {
                    Text(viewModel.elapsedTimeString)
                        .font(.largeTitle)
                        .monospacedDigit()
                    Text("Today: \(viewModel.totalTodayString)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            HStack(spacing: 16) {
                Button(action: viewModel.toggleTimer) {
                    Label(viewModel.isTimerRunning ? "Pause" : "Start", systemImage: viewModel.isTimerRunning ? "pause.fill" : "play.fill")
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.accentColor.opacity(0.15))
                        .cornerRadius(12)
                }

                Button(action: viewModel.stopTimer) {
                    Label("Stop", systemImage: "stop.fill")
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.red.opacity(0.15))
                        .cornerRadius(12)
                }

                Spacer()

                Button(action: viewModel.logManualSession) {
                    Label("Log", systemImage: "plus")
                }
            }
        }
        .padding()
        .background(.thinMaterial)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

struct StudyTimerView_Previews: PreviewProvider {
    static var previews: some View {
        StudyTimerView()
            .environmentObject(DashboardViewModel())
    }
}
