import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var viewModel: DashboardViewModel
    @EnvironmentObject private var streakViewModel: StreakViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                StudyTimerView()
                    .environmentObject(viewModel)

                DegreeSelectorView()
                    .environmentObject(viewModel)

                NotesView()
                    .environmentObject(viewModel)

                MagisterHomeworkView()
                    .environmentObject(viewModel)

                StreakView()
                    .environmentObject(streakViewModel)
            }
            .padding()
        }
        .onAppear {
            viewModel.loadInitialData()
            streakViewModel.refreshStreaks()
        }
    }
}

struct DashboardView_Previews: PreviewProvider {
    static var previews: some View {
        DashboardView()
            .environmentObject(DashboardViewModel())
            .environmentObject(StreakViewModel())
    }
}
