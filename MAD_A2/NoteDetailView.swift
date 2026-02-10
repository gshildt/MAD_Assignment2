internal import SwiftUI

struct NoteDetailView: View {
    @ObservedObject var viewModel: NotesViewModel
    let noteId: UUID
    
    var note: Note? {
        viewModel.notes.first { $0.id == noteId }
    }
    
    @State private var showingEdit = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let note = note {
                Text(note.title)
                    .font(.largeTitle)
                    .bold()
                    .strikethrough(note.isCompleted)
                
                Text(note.content)
                    .font(.body)
                    .strikethrough(note.isCompleted)
                
                Button {
                    viewModel.toggleCompletion(note)
                } label: {
                    Text(note.isCompleted ? "Mark as Incomplete" : "Mark as Completed")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(note.isCompleted ? .orange : .green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .shadow(color: .gray.opacity(0.3), radius: 3, x: 0, y: 2)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                )
            } else {
                Text("Note not found")
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Details")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Edit") {
                    showingEdit = true
                }
            }
        }
        .sheet(isPresented: $showingEdit) {
            if let note = note {
                AddEditNoteView(viewModel: viewModel, noteToEdit: note)
            }
        }
    }
}
