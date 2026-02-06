import SwiftUI

struct NoteDetailView: View {
    @ObservedObject var viewModel: NotesViewModel
    let note: Note
    
    @State private var showingEdit = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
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
            AddEditNoteView(viewModel: viewModel, noteToEdit: note)
        }
    }
}