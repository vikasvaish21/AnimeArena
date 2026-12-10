//
//  AnimeSearchResultRow.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 09/12/26.
//

import SwiftUI

struct AnimeSearchResultRow: View {
    let anime: AnimeDetail
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: anime.imageURL ?? "")) { phase in
                if let image = phase.image {
                    image
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)
                }
            }
            .frame(width: 65, height: 80)
            .clipShape(RoundedRectangle(cornerRadius: 8.0))
            
            
            Text(anime.title ?? "")
                .font(.system(size: 15, weight: .semibold))
                .lineLimit(2)
            
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    let anime = AnimeDetail(id: 1, title: "Gintama°", imageURL: "https://cdn.myanimelist.net/images/anime/3/72078.jpg", score: 9.05, type: .tv, episodes: 51, startDate: "Apr 2015 - Mar 2016", members: 703187)
    AnimeSearchResultRow(anime: anime)
}
