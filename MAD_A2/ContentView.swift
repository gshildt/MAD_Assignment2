import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: NotesViewModel
    @State private var showingAdd = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.notes) { note in
                    NavigationLink(value: note) {
                        VStack(alignment: .leading) {
                            Text(note.title)
                                .font(.headline)
                                .strikethrough(note.isCompleted)
                            Text(note.content)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .strikethrough(note.isCompleted)
                        }
                    }
                }
                .onDelete(perform: viewModel.deleteNotes)
            }
            .navigationDestination(for: Note.self) { note in
                NoteDetailView(viewModel: viewModel, note: note)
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
                }
            }
            .sheet(isPresented: $showingAdd) {
                AddEditNoteView(viewModel: viewModel)
            }
        }
    }
}