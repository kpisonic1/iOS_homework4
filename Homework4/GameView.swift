//
//  GameView.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

enum States {
    case correct, misplaced, wrong
}

struct Attempt {
    let words: [String]
    let states: [States]
    var trackLetters: Int = 0
}

struct GameView: View {
    
    static let wordList: [String] = [
        "PRAVA", "TRAVA", "KARLA",
        "TORBA", "ZAŠTO",
        "CVIJET", "VRATA"
    ]
    
    //read token from shared AuthService without passing it through views
    @Environment(AuthService.self) private var authService
    
    @State private var attempts: [Attempt] = []
    @State private var enterWord: String = ""
    //edit: no longer set in init, word comes from network
    @State private var solution: String = ""
    @State private var gameOver: Bool = false
    @State private var alertMessage: String = ""
    @State private var showAlert: Bool = false
    //track whether word is still being fetched
    @State private var isLoadingWord: Bool = true
    
    
    var body: some View {
        VStack(spacing: 0) {
            //show spinner while word is loading
            if isLoadingWord {
                ProgressView("Loading word...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    VStack(spacing: 4) {
                        ForEach(attempts.indices, id: \.self) { i in
                            wordRowView(letters: attempts[i].words, states: attempts[i].states, trackLetters: attempts[i].trackLetters)
                        }
                        if !gameOver {
                            CurrentInputView(inputText: $enterWord)
                        }
                        
                    }
                    .padding()
                }
                if !gameOver {
                    inputBar
                        .padding()
                }
            }
        }
        .alert(alertMessage, isPresented: $showAlert) {
            Button("OK") {
                
            }
        }
        //added task and fetch word when view appears
        .task {
            await loadWord()
        }
        //.navigationTitle(solution)
    }
    
    //fetch word from backend
    private func loadWord() async {
        isLoadingWord = true
        if let token = authService.token {
            do {
                solution = try await WordFetcher.fetchWord(token: token)
            } catch {
                print("Failed, using randomly chosen word from word list")
                solution = GameView.wordList.randomElement()!
            }
        } else {
            solution = GameView.wordList.randomElement()!
        }
        isLoadingWord = false
    }
    
    private func color(for state: States) -> Color {
        switch state {
        case .correct:
            return .green
        case .misplaced:
            return .yellow
        case .wrong:
            return Color.gray.opacity(0.3)
        }
    }
    
    private func wordRowView(letters: [String], states: [States], trackLetters: Int) -> some View {
        HStack(spacing: 8) {
            ForEach(0..<5, id: \.self) { i in
                let letter = i < letters.count ? letters[i] : ""
                let state: States = i < states.count ? states[i] : .wrong
                let tracked = i < trackLetters
                
                Text(letter)
                    .textCase(.lowercase)
                    .frame(width: 55, height: 55)
                    .background(tracked ? color(for: state) : Color.gray.opacity(0.3))
                    .font(.title2)
                    .fontWeight(.bold)
                    .animation(.easeInOut(duration: 0.2), value: trackLetters)
                
            }
        }
    }
    
    private var inputBar: some View {
        HStack {
            TextField("Pogodi...", text: $enterWord)
                .textFieldStyle(.roundedBorder)
                .onChange(of: enterWord) { newValue in
                    if newValue.count > 5 {
                        enterWord = String(newValue.prefix(5))
                    }
    
                }
            
            Button("Pošalji") {
                submitEnteredText()
            }
            .disabled(enterWord.count != 5)
        }
    }
    
    private func submitEnteredText() {
        let letters = enterWord.uppercased().reduce(into: [String]()) { result, char in
            result.append(String(char))
            
        }
        guard letters.count == 5 else { return }
        
        let states = evaluate(enterWord, against: solution)
        attempts.append(Attempt(words: letters, states: states))
        enterWord = ""
        
        let attemptIdx = attempts.count - 1
        
        Task {
            for i in 0..<5 {
                try? await Task.sleep(nanoseconds: 500000000)
                withAnimation(.easeInOut(duration: 0.2)) {
                    attempts[attemptIdx].trackLetters = i+1
                }
            }
            
            if states.allSatisfy({ $0 == .correct }) {
                alertMessage = "Riječ je pogođena"
                showAlert = true
                gameOver = true
            } else if attempts.count >= 6 {
                alertMessage = "Kraj igre, rješenje je bilo \(solution)"
                showAlert = true
                gameOver = true
            }
        }
        
        
    }
    
    private func evaluate(_ guess: String, against solution: String) -> [States] {
        let g = Array(guess.uppercased())
        let s = Array(solution.uppercased())
        var states = Array(repeating: States.wrong, count: 5)
        var f: [Character: Int] = [:]
        
        for char in s {
            f[char, default: 0] += 1
        }
        
        for i in 0..<5 where g[i] == s[i] {
            states[i] = .correct
            f[g[i]]! -= 1
        }
        
        for i in 0..<5 where states[i] != .correct {
            if let count = f[g[i]], count > 0 {
                states[i] = .misplaced
                f[g[i]]! -= 1
            }
        }
        
        return states
    }
}

struct CurrentInputView: View {
    @Binding var inputText: String
    
    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<5, id: \.self) { i in
                let letter = i < inputText.count ? String(inputText[inputText.index(inputText.startIndex, offsetBy: i)]) : ""
                
                Text(letter)
                    .textCase(.uppercase)
                    .frame(width: 55, height: 55)
                    .background(Color.gray.opacity(0.3))
                    .font(.title2)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .minimumScaleFactor(1)
                    .onTapGesture {
                        deleteLetterAt(position: i)
                    }
                
            }
        }
        
    }
    
    private func deleteLetterAt(position: Int) {
        guard position < inputText.count else { return }
        var chars = Array(inputText)
        chars.remove(at: position)
        inputText = String(chars)
    }
}

#Preview {
    NavigationStack {
        GameView()
            .environment(AuthService())
    }
}
