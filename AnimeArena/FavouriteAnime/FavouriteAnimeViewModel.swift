//
//  FavouriteAnimeViewModel.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 09/12/26.
//

import Foundation
@MainActor
@Observable

final class FavouriteAnimeViewModel {
    let repository: FavouriteAnimeRepositoryProtocol
    
    var favourites: [FavouriteAnime] = []
    init(repository: FavouriteAnimeRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchFavouritesAnime() {
        favourites = repository.fetchAllFavourites()
    }
    
    func removeFavourite(_ animeId: Int) {
        repository.removeFavourite(animeId)
        favourites.removeAll{$0.animeId == animeId}
    }
}


