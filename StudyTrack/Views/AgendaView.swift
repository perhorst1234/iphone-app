import SwiftUI

struct AgendaView: View {
    @EnvironmentObject private var viewModel: AgendaViewModel
    @State private var showingImportSheet = false

    var body: some View {
        List {
            Section(header: Text("Study agenda")) {
                ForEach(viewModel.studySessions) { event in
                    VStack(alignment: .leading) {
                        Text(event.title)
                            .font(.headline)
                        Text("\(event.startDate.formatted(date: .abbreviated, time: .shortened)) - \(event.endDate.formatted(date: .omitted, time: .shortened))")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        if let location = event.location {
                            Text(location)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .onDelete(perform: viewModel.deleteStudySession)
            }

            Section(header: Text("Google Calendar")) {
                if viewModel.googleEvents.isEmpty {
                    Text("No events imported yet")
                        .foregroundColor(.secondary)
                } else {
                    ForEach(viewModel.googleEvents) { event in
                        VStack(alignment: .leading) {
                            Text(event.title)
                                .font(.headline)
                            Text(event.startDate, style: .date)
                                .font(.caption)
                            if let location = event.location {
                                Text(location)
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingImportSheet = true }) {
                    Label("Import", systemImage: "arrow.down.circle")
                }
            }
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: viewModel.scheduleFocusNotifications) {
                    Label("Notify", systemImage: "bell")
                }
            }
        }
        .sheet(isPresented: $showingImportSheet) {
            ImportAgendaView(isPresented: $showingImportSheet)
                .environmentObject(viewModel)
        }
        .onAppear {
            viewModel.refresh()
        }
    }
}

private struct ImportAgendaView: View {
    @Binding var isPresented: Bool
    @EnvironmentObject private var viewModel: AgendaViewModel
    @State private var calendarURL: String = ""

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Google Calendar")) {
                    TextField("ICS feed URL", text: $calendarURL)
                    Button("Import") {
                        Task {
                            await viewModel.importGoogleCalendar(from: calendarURL)
                            isPresented = false
                        }
                    }
                    .disabled(calendarURL.isEmpty)
                }

                Section(header: Text("Create study session")) {
                    DatePicker("Start", selection: $viewModel.newSessionStart)
                    DatePicker("End", selection: $viewModel.newSessionEnd)
                    TextField("Title", text: $viewModel.newSessionTitle)
                    Button("Save") {
                        viewModel.addStudySession()
                        isPresented = false
                    }
                    .disabled(viewModel.newSessionTitle.isEmpty)
                }
            }
            .navigationTitle("Agenda tools")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { isPresented = false }
                }
            }
        }
    }
}
