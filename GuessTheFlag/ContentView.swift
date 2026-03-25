//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by tsu-na-gu on 2026/03/24.
//

import SwiftUI

struct ContentView: View {
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "UKraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var score = 0
    @State private var tappedNumber = 0
    @State private var gameCount = 0
    @State private var isGameOver: Bool = false
    @State private var correctCount = 0
    let maxGameCount = 8
    
    var body: some View {
        ZStack {
            RadialGradient(stops:[
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3),
            ], center: .top, startRadius: 200, endRadius: 400)
            .ignoresSafeArea(edges: .all)
            VStack(spacing: 30) {
                Text("Guess the Flag")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.white)
                Text("Tap the flag of")
                    .foregroundStyle(.white)
                    .font(.subheadline.weight(.heavy))
                Text(countries[correctAnswer])
                    .foregroundStyle(.white)
                    .font(.largeTitle.weight(.semibold))
                
                
                ForEach(0..<3) { number in
                    Button {
                        flagTapped(number)
                    } label: {
                        Image(countries[number])
                            .clipShape(.capsule)
                            .shadow(radius:5)
                    }
                }
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
            }
            .padding()
            .frame(maxWidth: .infinity)
            .scrollTargetLayout()
            .padding(.vertical, 20)
            .background(.regularMaterial)
            .clipShape(.rect(cornerRadius: 20))
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            if scoreTitle == "Wrong!" {
                Text("Thats the flag of \(countries[tappedNumber]).")
            }
            Text("Your score is \(score)")
        }
        .alert("Reach Max Count of The Game", isPresented: $isGameOver) {
            Button("Restart") {
                restartTheGame()
            }
        } message: {
            Text("Your Correct \(correctCount) in \(maxGameCount) attempts ")
        }
    }
    func restartTheGame() {
        score = 0
        gameCount = 0
        isGameOver = false
        askQuestion()
    }
    func flagTapped(_ number: Int) {
        tappedNumber = number
        gameCount += 1
        if (gameCount >= maxGameCount) {
            isGameOver = true
            return
        }
        if number == correctAnswer {
            scoreTitle = "Correct!"
            correctCount += 1
            score += 10
        } else {
            scoreTitle = "Wrong!"
            score -= 10
        }
        
        showingScore = true
    }
    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
}

#Preview {
    ContentView()
}
