import SwiftUI

struct StreakView: View {
    @EnvironmentObject private var viewModel: StreakViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Streaks")
                    .font(.headline)
                Spacer()
                Text("Current: \(viewModel.currentStreak) 🔥")
                    .font(.headline)
                Text("Best: \(viewModel.bestStreak)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            HStack(spacing: 12) {
                ForEach(viewModel.weekdays, id: \.self) { day in
                    VStack {
                        Text(day.prefix(1))
                            .font(.caption)
                        Circle()
                            .fill(viewModel.completedDays.contains(day) ? Color.accentColor : Color(.systemGray5))
                            .frame(width: 16, height: 16)
                    }
                }
            }
        }
        .padding()
        .background(.thinMaterial)
        .cornerRadius(16)
    }
}

struct StreakView_Previews: PreviewProvider {
    static var previews: some View {
        StreakView()
            .environmentObject(StreakViewModel())
    }
}
