//
//  PreviewContainer.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/15.
//

import Foundation
import SwiftData
import SwiftUI

struct GameScoreSampleData: PreviewModifier {
    static func makeSharedContext() async throws -> ModelContainer {
        let container = try ModelContainer(for: GameRecord.self, configurations: .init(isStoredInMemoryOnly: true))
        GameRecord.sampleData.forEach { container.mainContext.insert($0) }
        return container
    }
    
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    @MainActor static var gameScoreSampleData: Self = .modifier(GameScoreSampleData())
}
