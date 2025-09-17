//
//  WMTApp.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/08/12.
//

import SwiftUI
import SwiftData

@main
struct WMTApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView() 
        }
        .modelContainer(for: GameRecord.self)
    }
}
