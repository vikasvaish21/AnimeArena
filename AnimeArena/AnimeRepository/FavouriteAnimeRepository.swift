//
//  FavouriteAnimeRepository.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 09/12/26.
//

import SwiftData
import Foundation

@MainActor
protocol FavouriteAnimeRepositoryProtocol {
    func isFavourite(_ animeId: Int) -> Bool
    func addFavourite(_ anime: AnimeDetail)
    func removeFavourite(_ animeId: Int)
    func fetchAllFavourites() -> [FavouriteAnime]
    
}

final class FavouriteAnimeRepository: FavouriteAnimeRepositoryProtocol {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func isFavourite(_ animeId: Int) -> Bool {
        let descriptor = FetchDescriptor<FavouriteAnime>()
        let favourite = (try? modelContext.fetch(descriptor)) ?? []
        return favourite.contains {
            $0.animeId == animeId
        }
    }
    
    func addFavourite(_ anime: AnimeDetail) {
        let favourite = FavouriteAnime(animeId: anime.id, title: anime.title ?? "", imageUrl: anime.imageURL ?? "")
        modelContext.insert(favourite)
    }
    
    func removeFavourite(_ animeId: Int) {
        let descriptor = FetchDescriptor<FavouriteAnime>()
        guard let favourite = try? modelContext.fetch(descriptor), let favourite = favourite.first(where: {
            $0.animeId == animeId
        }) else {
            return
        }
        modelContext.delete(favourite)
    }
    
    func fetchAllFavourites() -> [FavouriteAnime] {
        let desciptor = FetchDescriptor<FavouriteAnime>(
            sortBy: [SortDescriptor(\.title)]
        )
        return (try? modelContext.fetch(desciptor)) ?? []
    }
    
}
