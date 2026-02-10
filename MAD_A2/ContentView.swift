internal import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: NotesViewModel
    @State private var showingAdd = false
    
    var incompleteNotes: [Note] {
        viewModel.notes.filter { !$0.isCompleted }
    }
    
    var completedNotes: [Note] {
        viewModel.notes.filter { $0.isCompleted }
    }
    
    var body: some View {
        let incompletes = incompleteNotes
        let completes = completedNotes
        return NavigationStack {
            List {
                DisclosureGroup("Incomplete Notes") {
                    ForEach(incompletes.indices, id: \.self) { idx in
                        let note = incompletes[idx]
                        NavigationLink(value: note.id) {
                            NoteRow(note: note)
                        }
                        .accessibilityLabel("Note titled \(note.title), content \(note.content), status incomplete")
                        .accessibilityHint("Double tap to view and edit this note")
                        .listRowBackground(idx % 2 == 0 ? Color.clear : Color.gray.opacity(0.2))
                    }
                    .onDelete { offsets in
                        let notesToDelete = offsets.map { incompletes[$0] }
                        for note in notesToDelete {
                            if let index = viewModel.notes.firstIndex(of: note) {
                                viewModel.deleteNotes(at: IndexSet([index]))
                            }
                        }
                    }
                }
                .accessibilityHint("Tap to expand or collapse the list of incomplete notes")

                DisclosureGroup("Completed Notes") {
                    ForEach(completes.indices, id: \.self) { idx in
                        let note = completes[idx]
                        NavigationLink(value: note.id) {
                            NoteRow(note: note)
                        }
                        .accessibilityLabel("Note titled \(note.title), content \(note.content), status completed")
                        .accessibilityHint("Double tap to view and edit this note")
                        .listRowBackground(idx % 2 == 0 ? Color.clear : Color.gray.opacity(0.2))
                    }
                    .onDelete { offsets in
                        let notesToDelete = offsets.map { completes[$0] }
                        for note in notesToDelete {
                            if let index = viewModel.notes.firstIndex(of: note) {
                                viewModel.deleteNotes(at: IndexSet([index]))
                            }
                        }
                    }
                }
                .accessibilityHint("Tap to expand or collapse the list of completed notes")
            }
            .listStyle(.insetGrouped)     
            .navigationDestination(for: UUID.self) { noteId in
                if viewModel.notes.first(where: { $0.id == noteId }) != nil {
                    NoteDetailView(viewModel: viewModel, noteId: noteId)
                }
            }
            .navigationTitle("My Notes")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .accessibilityLabel("Add new note")
                    .accessibilityHint("Opens a sheet to create a new note")
                }
            }
            .sheet(isPresented: $showingAdd) {
                AddEditNoteView(viewModel: viewModel)
            }
        }
    }
}

private struct NoteRow: View {
    let note: Note

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(note.title)
                    .font(.headline)
                    .strikethrough(note.isCompleted)
                Text(note.content)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .strikethrough(note.isCompleted)
            }
            Spacer()
            if note.isCompleted {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                    .font(.title3)
                    .accessibilityHidden(true)
            }
        }
    }
}

#Preview {
    ContentView(viewModel: NotesViewModel())
}
