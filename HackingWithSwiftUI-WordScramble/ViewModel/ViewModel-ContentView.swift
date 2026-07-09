//
//  ViewModel-ContentView.swift
//  HackingWithSwiftUI-WordScramble
//
//  Created by Michael Jones on 09/07/2026.
//

import Foundation
import SwiftUI

extension ContentView {
    @Observable
    class ViewModel {
        /// Empty [String] that contains all the words already used.
        var usedWords: [String] = [String]()
        /// The word and letters within the word that use needs to use.
        var rootWord: String = String()
        /// Word passed in by the user.
        var newWord: String = String()
        /// Tracks the players score.
        var playerScore = 0
        
        var errorTitle: String = String()
        var errorMessage: String = String()
        var showingError: Bool = false
        
        func wordError(title: String, message: String) {
            errorTitle = title
            errorMessage = message
            showingError = true
        }
        
        /// Checks whether the word passed in has already been used by the player.
        /// - Parameter word: The word passed in by the player.
        /// - Returns: Returns true if the word has not be used yet or false if the word has already been used.
        func isOriginal(word: String) -> Bool {
            return !usedWords.contains(word)
        }
        
        /// Checks weather the word passed in is possible with the letters available in the root word.
        /// - Parameter word: The word passed in by the player.
        /// - Returns: Returns true if the word contains the letters in the root word or false if the word does not contain a letter from the root word.
        func isPossible(word: String) -> Bool {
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
        func isReal(word: String) -> Bool {
            let checker = UITextChecker() // An Apple API that checks text for spelling errors.
            let range = NSRange(location: 0, length: word.utf16.count) // Creates a NSRange covering the entire length of the word passed in.
            let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en") // Using the UITextChecker API, this checks for any misspelled word in the given range of the input String (the players word).
            
            return misspelledRange.location == NSNotFound // If no misspelled part is found (NSNotFound) the function will return true (it's a real word) else it will return false.
        }
        
        func addNewWord() {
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
        func startGame() {
            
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
    }
}
