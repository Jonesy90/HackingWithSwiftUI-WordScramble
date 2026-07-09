//
//  ContentView.swift
//  HackingWithSwiftUI-WordScramble
//
//  Created by Michael Jones on 11/06/2026.
//

/*
 Challenges
 
 1. Disallow answers that are shorter than three letters or are just our start word. - DONE!
 
 2. Add a toolbar button that calls startGame(), so users can restart with a new word whenever they want to. - DONE!
 
 3. Put a text view somewhere so you can track and show the player’s score for a given root word. How you calculate score is down to you, but something involving number of words and their letter count would be reasonable.
*/

import SwiftUI

struct ContentView: View {
    @State private var viewModel = ViewModel()
    
    @State private var usedWords = [String]() // Empty string that contains all the words already added.
    @State private var rootWord = "" // The word and letters within the word that the user needs to use.
    @State private var newWord = "" // The word passed in by the user.
    @State private var playerScore = 0 // Tracks the player score.
    
    // Alert error handling
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    @State private var showingError = false
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Enter your word", text: $newWord)
                        .textInputAutocapitalization(.never) // A TextField modifier to prevent the input text being capitalised.
                }
                
                Section {
                    ForEach(usedWords, id: \.self) { word in
                        HStack {
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                Text("Score: \(playerScore)")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .font(.title)
            }
            .navigationTitle(rootWord)
            .onSubmit(addNewWord)
            .onAppear(perform: startGame)
            .alert(errorTitle, isPresented: $showingError) {
                Button("Okay") { }
            } message: {
                Text(errorMessage)
            }
            .toolbar {
                Button("New Game", action: startGame)
            }
        }
    }
    
    /// Cleans the users input, validates the input is not empty, inserts the word at the top of the list of 'usedWords' and clears the textField for the next entry.
    private func addNewWord() {
        // This constant takes the newWord entered, converts it to lowercase and removes any whitespaces.
        let answer = newWord.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard answer.count > 3 else {
            wordError(title: "Word too short", message: "Words need to be at least 4 letters")
            return
        }
        
        guard answer != rootWord else {
            wordError(title: "Nice try...", message: "You can't use the starting word!")
            return
        }
        
        guard isOriginal(word: answer) else {
            wordError(title: "Word used already", message: "Be more original")
            return
        }
        
        guard isPossible(word: answer) else {
            wordError(title: "Invalid word", message: "You can't spell that word from \(rootWord)")
            return
        }
        
        guard isReal(word: answer) else {
            wordError(title: "Word not real", message: "You can do better than that")
            return
        }
        
        withAnimation {
            usedWords.insert(answer, at: 0) // Insert the answer into the 'usedWords' array at position 0.
        }
        
        playerScore += answer.count
        
        newWord = ""
    }
    
    /// Selects a random starting word for the game. It loads a list of possibilities from a file in the app Bundle.
    private func startGame() {
        
        usedWords.removeAll()
        newWord = ""
        playerScore = 0
        
        // Locates the file
        if let startWordsURL = Bundle.main.url(forResource: "start", withExtension: "txt") {
            // Loads the contents of the file.
            if let startWords = try? String(contentsOf: startWordsURL, encoding: .utf8) {
                // Parses the String, creates a [String] and picks a random word from the array.
                let allWords = startWords.split(separator: "\n")
                let randomWord = String(allWords.randomElement() ?? "silkworm")
                rootWord = randomWord
                return
            }
        }
        
        // A fatalError is thrown if locating or reading the file fails.
        fatalError("Could not load start.txt from bundle.")
    }
    
    /// Checks whether the word passed in has already been used by the player.
    /// - Parameter word: The word passed in by the player.
    /// - Returns: Returns true if the word has not be used yet or false if the word has already been used.
    private func isOriginal(word: String) -> Bool {
        return !usedWords.contains(word)
    }
    
    /// Checks weather the word passed in is possible with the letters available in the root word.
    /// - Parameter word: The word passed in by the player.
    /// - Returns: Returns true if the word contains the letters in the root word or false if the word does not contain a letter from the root word.
    private func isPossible(word: String) -> Bool {
        var inputWord = rootWord // Creating a mutable copy of the rootWord.
        
        // Iterates over each character in the word passed in by the user.
        for letter in word {
            // For each letter in the users word, it checks if it's exists in the inputWord.
            // If found, it removes that letter from the inputWord.
            if let pos = inputWord.firstIndex(of: letter) {
                inputWord.remove(at: pos)
            } else {
                // Returns false if a letter is not found.
                return false
            }
        }
        // Returns true if all the letters match.
        return true
    }
    
    /// Checks if the word passed in is a valid, correctly spelled English word.
    /// - Parameter word: The word passed in by the player.
    /// - Returns: Returns true if the word is an English word and false if it is not an English word.
    private func isReal(word: String) -> Bool {
        let checker = UITextChecker() // An Apple API that checks text for spelling errors.
        let range = NSRange(location: 0, length: word.utf16.count) // Creates a NSRange covering the entire length of the word passed in.
        let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en") // Using the UITextChecker API, this checks for any misspelled word in the given range of the input String (the players word).
        
        return misspelledRange.location == NSNotFound // If no misspelled part is found (NSNotFound) the function will return true (it's a real word) else it will return false.
    }
    
    /// A helper method to show an error alert.
    /// - Parameters:
    ///   - title: Error title
    ///   - message: Error message.
    private func wordError(title: String, message: String) {
        errorTitle = title
        errorMessage = message
        showingError = true
    }
}

#Preview {
    ContentView()
}
