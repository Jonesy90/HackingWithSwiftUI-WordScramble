//
//  ContentView.swift
//  HackingWithSwiftUI-WordScramble
//
//  Created by Michael Jones on 11/06/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = ViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Enter your word", text: $viewModel.newWord)
                        .textInputAutocapitalization(.never) // A TextField modifier to prevent the input text being capitalised.
                }
                
                Section {
                    ForEach(viewModel.usedWords, id: \.self) { word in
                        HStack {
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                Text("Score: \(viewModel.playerScore)")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .font(.title)
            }
            .navigationTitle(viewModel.rootWord)
            .onSubmit(viewModel.addNewWord)
            .onAppear(perform: viewModel.startGame)
            .alert(viewModel.errorTitle, isPresented: $viewModel.showingError) {
                Button("Okay") { }
            } message: {
                Text(viewModel.errorMessage)
            }
            .toolbar {
                Button("New Game", action: viewModel.startGame)
            }
        }
    }
}

#Preview {
    ContentView()
}
