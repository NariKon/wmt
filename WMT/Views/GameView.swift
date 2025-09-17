//
//  GameView.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/17.
//

import SwiftUI

struct VisibleModifier : ViewModifier {
    let visible:Bool
    @ViewBuilder
    func body(content: Content) -> some View {
        if visible == false {
            content.hidden()
        } else {
            content
        }
    }
}

extension View {
    func visible(_ visible:Bool) -> some View {
        modifier(VisibleModifier(visible: visible))
    }
}

enum GameState {
    case displaying, answering, correct
    case wrong(String)
    
    var status: String {
        switch (self) {
        case .displaying:
            "Try to remember"
        case .answering:
            "Enter your answer!"
        case .correct:
            "Correct!"
        case .wrong(let content):
            "Wrong... Answer is \(content)"
        }
    }
}

struct GameView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var input: [Int] = []
    @State private var answer: [Int] = [1,2,3]
    @State private var display: String = ""
    @State private var gameState: GameState = .displaying
    
    private let gameLogic: GameLogic = GameLogic()
    
    var userInputText: String {
        return input.count == 0 ? "..." : input.map(String.init).joined(separator: "")
    }
    
    var body: some View {
        VStack {
            ProgressView(value: Double(gameLogic.currentQuizNum), total: Double(gameLogic.goalQuizNum))
            {
                HStack {
                    Button("Quit") {
                        dismiss()
                    }
                    Spacer()
                    Text("\(gameLogic.currentQuizNum)/\(gameLogic.goalQuizNum)")
                }
            }
            .padding(.horizontal)
            
            Spacer()
            Text("\(display)")
                .font(.title.bold())
                .padding(.bottom)
            
            Text(userInputText)
                .font(.largeTitle).bold()
                .padding(.horizontal, 30)
            
            Divider()
                .padding(.horizontal, 30)
            
            Spacer()
            Text(gameState.status)
//                .visible(input.count >= answer.count)
            Spacer()
            
            Keypad(input: $input)
                .onChange(of: input) {
                    let (isSameDigitNumber, isSameAnswer) = gameLogic.check(input)
                    
                    if isSameDigitNumber {
                        gameState = isSameAnswer ? .correct : .wrong("123")
                        Task {
                            try await Task.sleep(for: .seconds(1))
                            gameState = .displaying
                            input = []
                            if gameLogic.next() {
                                dismiss()
                            } else {
                                await displayQuiz()
                            }
                        }
                    }

                }
        }
        .padding([.top, .bottom], 30)
        .onAppear {
            gameLogic.start()
            Task {
                await displayQuiz()
            }
        }
    }
    
    func displayQuiz() async {
        gameState = .displaying
        for await quiz in try! await gameLogic.displayQuiz() {
            display = quiz
        }
        gameState = .answering
    }
}

#Preview {
    GameView()
}
