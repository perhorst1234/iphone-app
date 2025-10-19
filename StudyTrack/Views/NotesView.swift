import SwiftUI

struct NotesView: View {
    @EnvironmentObject private var viewModel: DashboardViewModel
    @State private var noteText: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Next session notes")
                    .font(.headline)
                Spacer()
                Button("Save") {
                    viewModel.saveNote(noteText)
                }
                .disabled(noteText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }

            TextEditor(text: Binding(
                get: {
                    noteText.isEmpty ? viewModel.nextSessionNote : noteText
                },
                set: { newValue in
                    noteText = newValue
                }
            ))
            .frame(height: 120)
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.2)))

            if !viewModel.previousNotes.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Previous notes")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    ForEach(viewModel.previousNotes, id: \.self) { note in
                        Text(note)
                            .padding(8)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(8)
                    }
                }
            }
        }
        .padding()
        .background(.thinMaterial)
        .cornerRadius(16)
        .onAppear {
            noteText = viewModel.nextSessionNote
        }
    }
}

struct NotesView_Previews: PreviewProvider {
    static var previews: some View {
        NotesView()
            .environmentObject(DashboardViewModel())
    }
}
