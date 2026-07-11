# Hacking With SwiftUI - Word Scramble

## Description
This game shows a player a random eight-letter word, and the task is for the user to make words out of the provided word. E.g., If the starter words is "alarming", the user an spell out "alarm", "ring" or "main".

With this we have to make sure the word provided by the user is also valid.
1. It must be an actual English word.
2. It must be more than 3 letters long.
3. It must be a unique word (it hasn't been played before).
4. It can't be the same as the random word provided.

## What I Learned
- Additional modifiers I haven't seen before (E.g., 'safeAreaInsert', 'onSubmit', 'onAppear').
- To identify if the word provided by the user is real, the UITextChecker and NSRange APIs are required. UITextChecker to check the text for spelling errors and NSRange to cover the entire length of the word supplied. From there, we use the function 'rangeOfMisspelledWord' to check the word supplied.
- Reading from the App Bundle. In this application we are loading and parsing the contents of txt file and pulling in a random word from that file. All of this is done by reading from the App Bundle using URL.

## What it looks like
<img width="165" height="358.5" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-06-12 at 11 16 40" src="https://github.com/user-attachments/assets/a4abb683-bedb-4fa0-9c21-ae2f2d3f2213" />
<img width="165" height="358.5" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-06-12 at 11 16 50" src="https://github.com/user-attachments/assets/656a7fbf-e5f3-450f-a16e-48581df5dcac" />
<img width="165" height="358.5" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-06-12 at 11 16 59" src="https://github.com/user-attachments/assets/590fc328-1118-410e-a55a-d2e897443baf" />
<img width="165" height="358.5" alt="Simulator Screenshot - iPhone 17 Pro Max - 2026-06-12 at 11 17 14" src="https://github.com/user-attachments/assets/88e12ce8-36f9-40f2-aa22-e1d873e731c9" />

## Other challenges
- Be cool to introduce some memory management so the playerScore is kept when the application closes (@AppStorage?).
- Some sort of celebration animation is triggered when the player beats their top score.
- ~Refactor projects so that it conforms to the MVVM design.~ 
