//
//  AnimeArenaRootView.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 09/12/26.
//

import SwiftUI
import SwiftData

struct AnimeArenaRootView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var container: AppContainer?
    var body: some View {
        Group {
            if let container {
                AllAnimeView(viewModel: AllAnimeViewModel(repository: container.animeRepository), repository: container.animeRepository, favouriteRepository: container.favouriteRepository)
            } else {
                ProgressView()
            }
        }
        .onAppear {
            if container == nil {
                container = AppContainer(modelContext: modelContext)
            }
        }
    }
}

#Preview {
    AnimeArenaRootView()
}
