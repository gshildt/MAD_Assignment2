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
        NavigationStack {
            List {
                DisclosureGroup("Incomplete Notes") {
                    ForEach(incompleteNotes.indices, id: \.self) { idx in
                        let note = incompleteNotes[idx]
                        NavigationLink(value: note.id) {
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
                                        .accessibilityHidden(true) // Decorative
                                }
                            }
                        }
                        .accessibilityLabel("Note titled \(note.title), content \(note.content), status incomplete")
                        .accessibilityHint("Double tap to view and edit this note")
                        .listRowBackground(idx % 2 == 0 ? Color.clear : Color.gray.opacity(0.1))
                        .listRowSeparatorTint(.gray)
                    }
                    .onDelete { offsets in
                        // Handle delete for incomplete notes
                        let notesToDelete = offsets.map { incompleteNotes[$0] }
                        for note in notesToDelete {
                            if let index = viewModel.notes.firstIndex(of: note) {
                                viewModel.deleteNotes(at: IndexSet([index]))
                            }
                        }
                    }
                }
                .accessibilityHint("Tap to expand or collapse the list of incomplete notes")
                
                DisclosureGroup("Completed Notes") {
                    ForEach(completedNotes.indices, id: \.self) { idx in
                        let note = completedNotes[idx]
                        NavigationLink(value: note.id) {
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
                                        .accessibilityHidden(true) // Decorative
                                }
                            }
                        }
                        .accessibilityLabel("Note titled \(note.title), content \(note.content), status completed")
                        .accessibilityHint("Double tap to view and edit this note")
                        .listRowBackground(idx % 2 == 0 ? Color.clear : Color.gray)
                        .listRowSeparatorTint(.gray)
                    }
                    .onDelete { offsets in
                        // Handle delete for completed notes
                        let notesToDelete = offsets.map { completedNotes[$0] }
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
                if let note = viewModel.notes.first(where: { $0.id == noteId }) {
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

#Preview {
    ContentView(viewModel: NotesViewModel())
}
