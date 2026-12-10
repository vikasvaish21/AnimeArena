//
//  FavouriteListView.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 09/12/26.
//

import SwiftUI
import SwiftData

struct FavouriteListView: View {
    @State private var viewModel : FavouriteAnimeViewModel
    
    init(repository: FavouriteAnimeRepositoryProtocol) {
       _viewModel = State(initialValue: FavouriteAnimeViewModel(repository: repository))
    }
    var body: some View {
        List {
            ForEach(viewModel.favourites) { anime in
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: anime.imageUrl)) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 65, height: 85)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    Text(anime.title)
                        .font(.headline)
                    
                    Spacer()
                    
                    Button {
                        viewModel.removeFavourite(anime.animeId)
                    } label: {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.red)
                    }
                }
            }
        }
        .navigationTitle("My Favourites")
        .onAppear {
            viewModel.fetchFavouritesAnime()
        }
    }
}

#Preview {
    if let modelContainer = try? ModelContainer(
        for: FavouriteAnime.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    ) {
        let container = AppContainer(
            modelContext: modelContainer.mainContext
        )
        
        FavouriteListView(
            repository: container.favouriteRepository
        )
        .modelContainer(modelContainer)
    } else {
        Text("Failed to initialize SwiftData")
    }
}
