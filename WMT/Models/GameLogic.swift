//
//  GameEngine.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/17.
//

import Foundation
import SwiftData

class GameLogic {
    private var gameRecord: GameRecord
    private var startTime: DispatchTime = .now()
    private var answer: [Int] = []
    private var quizType: GameLevel.QuizType = .forward

    private let context: ModelContext
    
    var goalQuizNum: Int {
        gameRecord.gameLevel.totalQuestions
    }
    
    var currentQuizNum: Int {
        gameRecord.totalQuestions
    }
    
    init() {
        gameRecord = GameRecord(date: Date.now, duration: 0, total: 0, correct: 0)
        
        let container = try! ModelContainer(for: GameRecord.self)
        context = ModelContext(container)
    }
    
    func start() {
        gameRecord = GameRecord(date: Date.now, duration: 0, total: 0, correct: 0)
        
        if let level = UserDefaults.standard.string(forKey: "gameLevel") {
            let jsonData = level.data(using: .utf8)!
            if let docoded = try? JSONDecoder().decode(GameLevel.self, from: jsonData) {
                gameRecord.gameLevel = docoded
            }
        } else {
            gameRecord.gameLevel = .easy
        }

        updateAnswer()
        
        startTime = DispatchTime.now()
    }
    
    func check(_ input: [Int]) -> (sameDigitNumber: Bool, correctAnswer: Bool) {
        if input == answer {
            gameRecord.correctAnswers += 1
            return (true, true)
        } else {
            return (input.count == answer.count, false)
        }
    }
    
    func next() -> Bool {
        gameRecord.totalQuestions += 1
        if gameRecord.totalQuestions == goalQuizNum {
            end()
            return true
        } else {
            updateAnswer()
            return false
        }
    }
    
    private func updateAnswer() {
        let randomNumbers = Array<Int>(1...gameRecord.gameLevel.quizDigits).map { _ in
            Int.random(in: 0...9)
        }
        
        quizType = switch gameRecord.gameLevel.problemType {
        case .random:
            Bool.random() ? .forward : .reverse
        default:
            gameRecord.gameLevel.problemType
        }
        
        answer = quizType == .forward ? randomNumbers : randomNumbers.reversed()
    }
    
    func displayQuiz() async throws -> AsyncStream<String> {
        AsyncStream { continuation in
            Task {
                for digit in answer {
                    continuation.yield("\(digit)")
                    try await Task.sleep(for: .seconds(1))
                }
                continuation.yield(quizType.rawValue)
                continuation.finish()
            }
        }
    }
    
    func end() {
        gameRecord.duration = Double(DispatchTime.now().uptimeNanoseconds - startTime.uptimeNanoseconds) / 1_000_000_000
        context.insert(gameRecord)
        try? context.save()
    }
}
