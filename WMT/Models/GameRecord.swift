//
//  GameScore.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/15.
//

import Foundation
import SwiftData

@Model
class GameRecord {
    var Id: UUID
    var playedDate: Date
    var duration: TimeInterval // Duration
    var totalQuestions: Int
    var correctAnswers: Int
    var gameLevel: GameLevel

    init(Id: UUID = UUID(), date: Date, duration: TimeInterval, total: Int, correct: Int, gameLevel: GameLevel = GameLevel.easy) {
        self.Id = Id
        self.playedDate = date
        self.duration = duration
        self.totalQuestions = total
        self.correctAnswers = correct
        self.gameLevel = gameLevel
    }
}

extension GameRecord {
    static var sampleData: [GameRecord] {
        let today = Date()
        
        return [
            GameRecord(date: Calendar.current.date(byAdding: .day, value: -1, to: today)!, duration: 100, total: 10, correct: 9, gameLevel: .easy),
            GameRecord(date: Calendar.current.date(byAdding: .day, value: -1, to: today)!, duration: 200, total: 20, correct: 19, gameLevel: .medium),
            GameRecord(date: Calendar.current.date(byAdding: .day, value: -1, to: today)!, duration: 300, total: 20, correct: 19, gameLevel: .hard),
            GameRecord(date: today, duration: 100, total: 10, correct: 9, gameLevel: .easy),
            GameRecord(date: today, duration: 200, total: 20, correct: 19, gameLevel: .medium),
            GameRecord(date: today, duration: 300, total: 20, correct: 19, gameLevel: .hard),
            GameRecord(date: Calendar.current.date(byAdding: .day, value: +1, to: today)!, duration: 100, total: 10, correct: 9, gameLevel: .easy),
            GameRecord(date: Calendar.current.date(byAdding: .day, value: +1, to: today)!, duration: 200, total: 20, correct: 19, gameLevel: .medium),
            GameRecord(date: Calendar.current.date(byAdding: .day, value: +1, to: today)!, duration: 300, total: 20, correct: 19, gameLevel: .hard),
        ]
    }
}
