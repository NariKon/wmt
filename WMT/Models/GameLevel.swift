//
//  GameLevel.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/15.
//

import Foundation
import UIKit

struct GameLevel {
    var totalQuestions: Int
    var quizDigits: Int
    
    enum QuizType: String, CaseIterable, Codable, RawRepresentable {
        case forward, reverse, random
    }
    var problemType: QuizType
    
    init(totalQuestions: Int, quizDigits: Int, problemType: QuizType) {
        self.totalQuestions = totalQuestions
        self.quizDigits = quizDigits
        self.problemType = problemType
    }
}

extension GameLevel {
    static var easy: GameLevel {
        .init(totalQuestions: 15, quizDigits: 4, problemType: .forward)
    }
    
    static var medium: GameLevel {
        .init(totalQuestions: 15, quizDigits: 6, problemType: .forward)
    }
    
    static var hard: GameLevel {
        .init(totalQuestions: 15, quizDigits: 8, problemType: .random)
    }
}

extension GameLevel: Codable {
    enum CodingKeys: String, CodingKey {
        case totalQuestions
        case quizDigits
        case problemType
    }
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(totalQuestions, forKey: .totalQuestions)
        try container.encode(quizDigits, forKey: .quizDigits)
        try container.encode(problemType, forKey: .problemType)
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.totalQuestions = try container.decode(Int.self, forKey: .totalQuestions)
        self.quizDigits = try container.decode(Int.self, forKey: .quizDigits)
        self.problemType = try container.decode(QuizType.self, forKey: .problemType)
    }
}

extension GameLevel: RawRepresentable {
    typealias RawValue = String
    
    init?(rawValue: RawValue) {
        guard let data = rawValue.data(using: .utf8),
              let result = try? JSONDecoder().decode(GameLevel.self, from: data) else {
            return nil
        }
        self = result
    }
    
    var rawValue: RawValue {
        guard let data = try? JSONEncoder().encode(self) else {
            return ""
        }
        return String(decoding: data, as: UTF8.self)
    }
}
