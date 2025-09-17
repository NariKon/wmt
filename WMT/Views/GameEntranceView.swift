//
//  GameEntranceView.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/17.
//

import SwiftUI

struct GameEntranceView: View {
    @State private var isPlayingGame = false
    var body: some View {
        Button("Start Training") {
            isPlayingGame = true
        }
        .sheet(isPresented: $isPlayingGame) {
            GameView()
        }
    }
}

#Preview {
    GameEntranceView()
}
