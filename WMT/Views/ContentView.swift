//
//  ContentView.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/08/12.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    enum Tab {
        case record, digitSpan, dnb, preference
    }
    
    @State private var selectedTab: Tab = .digitSpan
    
    var body: some View {
        TabView(selection: $selectedTab) {
            RecordView()
                .tabItem {
                    Label("Record", systemImage: "chart.xyaxis.line")
                }.tag(Tab.record)
            
            GameEntranceView()
                .tabItem {
                    Label("Digit Span", systemImage: "numbers")
                }.tag(Tab.digitSpan)
            
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world!")
                    .foregroundStyle(Color.accentColor)
            }
            .tabItem {
                Label("DNB", systemImage: "square.grid.3x3.topleft.filled")
            }
            .tag(Tab.dnb)
            
            SettingView()
                .tabItem {
                    Label("Preference", systemImage: "line.3.horizontal")
                }
                .tag(Tab.preference)
        }
//        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.background)
    }
}

#Preview {
    ContentView()
}
