//
//  FavouriteAnime.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 09/12/26.
//
import SwiftData

@Model
final class FavouriteAnime {
    @Attribute(.unique)
    var animeId : Int
    var title: String
    var imageUrl: String
    
    init(animeId: Int, title: String, imageUrl: String) {
        self.animeId = animeId
        self.title = title
        self.imageUrl = imageUrl
    }
}
