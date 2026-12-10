//
//  AppContainer.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 25/10/26.
//

import Foundation
import SwiftData

@MainActor
final class AppContainer {
    let apiClient: APIClient
    let animeRepository: AnimeRepositoryProtocol
    let favouriteRepository: FavouriteAnimeRepositoryProtocol
    
    init(modelContext: ModelContext) {
        let apiClient = APIClient()
        self.apiClient = apiClient
        self.animeRepository = AnimeRepository(apiService: apiClient)
        self.favouriteRepository = FavouriteAnimeRepository(modelContext: modelContext)
    }
    
}
