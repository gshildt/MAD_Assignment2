//
//  MAD_A2App.swift
//  MAD_A2
//
//  Created by Greg Shildt on 2/6/26.
//

internal import SwiftUI

@main
struct NotesApp: App {
    @StateObject private var viewModel = NotesViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: viewModel)
        }
    }
}
