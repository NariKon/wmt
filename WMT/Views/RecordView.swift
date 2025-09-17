//
//  ScoreView.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/15.
//

import SwiftUI
import SwiftData
import Charts

struct GroupedScore: Identifiable {
    let id: UUID = UUID()
    let date: Date
    let correct: Int
    let incorrect: Int
}

struct RecordView: View {
    @Query(sort: \GameRecord.playedDate, order: .reverse) private var scores: [GameRecord]
    @Environment(\.modelContext) private var context
        
    var dummyScore: GameRecord
    init() {
        dummyScore = GameRecord(date: Date.now, duration: TimeInterval(30 + Int.random(in: 30...60)), total: 15, correct: Int.random(in: 10...15), gameLevel: .medium)
    }
    
    private var formatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter
    }
    
    func groupAndSum(_ scores: [GameRecord]) -> [GroupedScore] {
        let groupedItems = Dictionary(grouping: scores) { score in
            return Calendar.current.startOfDay(for: score.playedDate)
        }
        
        let result = groupedItems.map { (date, recordsOnDate) in
            return GroupedScore(date: date,
                                correct: recordsOnDate.reduce(0) { $0 + $1.correctAnswers },
                                incorrect: recordsOnDate.reduce(0) { $0 + $1.totalQuestions - $1.correctAnswers })
        }
        return result.sorted { $0.date < $1.date }
    }
    
    var groupedRecords: [GroupedScore] {
        groupAndSum(scores)
    }
    
    var body: some View {
        List {
            Section("Daily Record") {
                HStack {
                    Text("Daily Goal")
                    Spacer()
                    Gauge(value: Double(groupedRecords.last?.incorrect ?? 0)) {
                        Text("Daily goal")
                    } currentValueLabel: {
                        Text("\(groupedRecords.last?.correct ?? 0)")
                    } minimumValueLabel: {
                        Text("0")
                    } maximumValueLabel: {
                        Text("50")
                    }
                    .gaugeStyle(.accessoryCircular)
                    .tint(Gradient(colors: [.red, .yellow, .green]))
                    .scaleEffect(1.2)
                }
            }
            Section("Weekly Record") {
                Chart {
                    ForEach(groupedRecords) { records in
                        BarMark(x: .value("Date", records.date, unit: .day), y: .value("Score", records.correct))
                            .foregroundStyle(.green)
                        BarMark(x: .value("Date", records.date, unit: .day), y: .value("Score", records.incorrect))
                            .foregroundStyle(.red)
                    }
                    RuleMark(y: .value("Goal", 50))
                        .foregroundStyle(.gray)
                        
                }
                .chartXVisibleDomain(length: 3600 * 24 * 7)
                .chartScrollTargetBehavior(
                    .valueAligned(
                        matching: .init(hour: 0),
                        majorAlignment: .matching(.init(day: 1))))

                .chartXAxis {
                    AxisMarks(values: .stride(by: .day, count: 1)) {
                        AxisTick()
                        AxisGridLine()
                        AxisValueLabel(format: .dateTime.month().day())
                    }
                }
            }
            
            Section("Record") {
                ForEach(scores) { score in
                    HStack {
                        Text("\(formatter.string(from: score.playedDate))")
                        Spacer()
                        Text("Level: \(score.gameLevel.quizDigits)")
                        Text("\(score.correctAnswers)/\(score.totalQuestions)")
                    }
                }
            }
            
            Section("Utility") {
                Button("Add Dummy Score") {
                    context.insert(GameRecord(date: Calendar(identifier: .gregorian).date(from: DateComponents(year: 2025, month: 9, day: 17))!, duration: TimeInterval(30 + Int.random(in: 30...60)), total: 15, correct: Int.random(in: 10...15), gameLevel: .medium))
                    
                    try? context.save()
                }
                Button("Erase") {
                    try? context.delete(model: GameRecord.self)
                }
            }
        }
    }
//    private func updateDummyScore() {
//        dummyScore.duration = TimeInterval(30 + Int.random(in: 30...60))
//        dummyScore.correctAnswers = Int.random(in: 10...15)
//    }
}

#Preview(traits: .gameScoreSampleData) {
    @Previewable @Query(sort: \GameRecord.playedDate) var scrums: [GameRecord]
    RecordView()
}
