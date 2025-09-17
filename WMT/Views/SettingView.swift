//
//  SettingView.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/15.
//

import SwiftUI


struct SettingView: View {
    @AppStorage("gameLevel") var gameLevel: GameLevel = .easy
    
    @State private var isNotificationEnabled = true
    @State private var notificationTime: Date
    
    init() {
        self.notificationTime = Date.now //+ TimeInterval(60 * 60 * 3)
    }
    
    var body: some View {
        List {
            Section("General") {
                Stepper(value: $gameLevel.totalQuestions, in: 1...30, step: 5) {
                    HStack {
                        Text("Questions per session")
                        Spacer()
                        Text("\(gameLevel.totalQuestions)")
                    }
                }
                Stepper(value: $gameLevel.quizDigits, in: 1...30) {
                    HStack {
                        Text("Digits per question")
                        Spacer()
                        Text("\(gameLevel.quizDigits)")
                    }
                }
                
                VStack {
                    HStack {
                        Text("Digit order")
                        Spacer()
                    }
                    Picker("ProblemType", selection: $gameLevel.problemType) {
                        ForEach(GameLevel.QuizType.allCases, id: \.self) { quizType in
                            Text(quizType.rawValue).tag(quizType)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            
            Section("Nofication") {
                Toggle("Enable Daily Notification", isOn: $isNotificationEnabled.animation())
                    .onChange(of: isNotificationEnabled, initial: false) { oldValue, newValue in
                        if newValue {
                            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, _ in
                                if success {
                                    print("Permission granted")
                                }
                            }
                        }
                    }
                
                if isNotificationEnabled {
                    DatePicker("Daily Notification", selection: $notificationTime, displayedComponents: .hourAndMinute)
                        .onChange(of: notificationTime) { oldValue, newValue in
                            if oldValue != newValue {
                                let content = UNMutableNotificationContent()
                                content.title = "Training Time!"
                                content.body = "Train your working memory only for 5 minutes"
                                content.sound = .default
                                
                                let dateComponents = Calendar.current.dateComponents(in: TimeZone.current, from: notificationTime)
                                let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
                                let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
                                
                                UNUserNotificationCenter.current().add(request)
                                print(dateComponents)
                            }
                        }
                }
                Stepper(value: $gameLevel.quizDigits, in: 1...30) {
                    HStack {
                        Text("Daily Goal")
                        Spacer()
//                        Text("\(quizDigits)")
                    }
                }
            }
        }
    }
}

#Preview {
    SettingView()
}
