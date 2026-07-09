//
//  ViewModel-ContentView.swift
//  HackingWithSwiftUI-WordScramble
//
//  Created by Michael Jones on 09/07/2026.
//

import Foundation

extension ContentView {
    @Observable
    class ViewModel {
        var usedWords: [String] = [String]()
        var rootWord: String = ""
        var newWord: String = ""
        var playerScore = 0
        
        
    }
}
