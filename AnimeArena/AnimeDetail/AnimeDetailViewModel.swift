//
//  AnimeDetailViewmodel.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 08/12/26.
//

import Foundation
import Combine

@Observable
@MainActor
final class AnimeDetailViewModel {
    private let repository: FavouriteAnimeRepositoryProtocol
    let anime: AnimeDetail
    var isFavourite = false
    
    init(anime: AnimeDetail, repository: FavouriteAnimeRepositoryProtocol) {
        self.anime = anime
        self.repository = repository
        isFavourite = repository.isFavourite(anime.id)
    }
    
    func toogleFavourite() {
        if isFavourite {
            repository.removeFavourite(anime.id)
        } else {
            repository.addFavourite(anime)
        }
        isFavourite.toggle()
    }
    
}
