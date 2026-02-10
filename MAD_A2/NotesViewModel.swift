import Foundation
internal import Combine
internal import SwiftUI

class NotesViewModel: ObservableObject {
    @Published var notes: [Note] = [] {
        didSet { saveNotes() }
    }
    
    private let saveKey = "SavedNotes"
    
    init() {
        loadNotes()
    }
    
    func addNote(title: String, content: String) {
        let newNote = Note(title: title, content: content)
        notes.append(newNote)
    }
    
    func updateNote(_ note: Note, title: String, content: String) {
        if let index = notes.firstIndex(of: note) {
            notes[index].title = title
            notes[index].content = content
        }
    }
    
    func toggleCompletion(_ note: Note) {
        if let index = notes.firstIndex(of: note) {
            notes[index].isCompleted.toggle()
        }
    }
    
    func deleteNotes(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
    }
    
    private func saveNotes() {
        do {
            let data = try JSONEncoder().encode(notes)
            UserDefaults.standard.set(data, forKey: saveKey)
        } catch {
            print("Error saving notes: \(error)")
        }
    }
    
    private func loadNotes() {
        guard let data = UserDefaults.standard.data(forKey: saveKey) else { return }
        do {
            notes = try JSONDecoder().decode([Note].self, from: data)
        } catch {
            print("Error loading notes: \(error)")
            notes = []
        }
    }
}
