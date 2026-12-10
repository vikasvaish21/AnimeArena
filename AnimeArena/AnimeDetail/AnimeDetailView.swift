//
//  AnimeDetailView.swift
//  AnimeArena
//
//  Created by Vikas Vaish on 08/12/26.
//

import SwiftUI
import SwiftData

struct AnimeDetailView: View {
    let currentAnimeData: AnimeDetail
    private let favouriteRepository: FavouriteAnimeRepositoryProtocol
    @State private var viewModel: AnimeDetailViewModel
    @Environment(\.modelContext) private var modelContext
    @Query private var favorites: [FavouriteAnime]
    
    var isFavourite: Bool {
        favorites.contains {
            $0.animeId == currentAnimeData.id
        }
    }
    
    init(currentAnimeData: AnimeDetail, favouriteRepository: FavouriteAnimeRepositoryProtocol) {
        self.currentAnimeData = currentAnimeData
        self.favouriteRepository = favouriteRepository
        _viewModel = State(initialValue: AnimeDetailViewModel(anime: currentAnimeData, repository: favouriteRepository))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    AsyncImage(url: URL(string: currentAnimeData.imageURL!)) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFit()
                        } else if phase.error != nil {
                            Image("photo")
                                .foregroundStyle(.secondary)
                        } else {
                            ProgressView()
                        }
                    }
                    .frame(height: 300)
                    
                    
                    VStack(alignment: .leading, spacing: 5) {
                        HStack {
                            Text("Title: ")
                                .font(.system(size: 26, weight: .bold))
                            Text(currentAnimeData.title ?? "")
                                .font(.system(size: 22, weight: .medium))
                        }
                        .foregroundStyle(.black)
                        .fontDesign(.monospaced)
                        
                        HStack {
                            Text("Score: ")
                                .font(.system(size: 26, weight: .bold))
                            Text("\(String(currentAnimeData.score ?? 0.0))")
                                .font(.system(size: 22, weight: .medium))
                        }
                        .foregroundStyle(.black)
                        .fontDesign(.monospaced)
                        
                        
                        HStack {
                            Text("Type: ")
                                .font(.system(size: 26, weight: .bold))
                            Text(currentAnimeData.type?.rawValue ?? "")
                                .font(.system(size: 22, weight: .medium))
                        }
                        .foregroundStyle(.black)
                        .fontDesign(.monospaced)
                        
                        HStack {
                            Text("Episodes: ")
                                .font(.system(size: 26, weight: .bold))
                            Text("\(currentAnimeData.episodes ?? 0)")
                                .font(.system(size: 22, weight: .medium))
                        }
                        .foregroundStyle(.black)
                        .fontDesign(.monospaced)
                        
                        HStack {
                            Text("Start Date: ")
                                .font(.system(size: 26, weight: .bold))
                            Text(currentAnimeData.startDate ?? "")
                                .font(.system(size: 20, weight: .medium))
                        }
                        .foregroundStyle(.black)
                        .fontDesign(.monospaced)
                        
                        HStack {
                            Text("Members: ")
                                .font(.system(size: 26, weight: .bold))
                            Text("\(currentAnimeData.members ?? 0)")
                                .font(.system(size: 20, weight: .medium))
                        }
                        .foregroundStyle(.black)
                        .fontDesign(.monospaced)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top)
                }
                .padding(.horizontal)
                
            }
            .navigationTitle("Anime Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        toogleFavourite()
                    } label: {
                        Image(systemName: isFavourite ? "heart.fill" : "heart")
                            .foregroundStyle(.red)
                    }
                }
            }
        }
    }
    
    private func toogleFavourite() {
        if let favourite = favorites.first(where: {
            $0.animeId == currentAnimeData.id
        }) {
            modelContext.delete(favourite)
        } else {
            let favourite = FavouriteAnime(animeId: currentAnimeData.id ?? 0, title: currentAnimeData.title ?? "", imageUrl: currentAnimeData.imageURL ?? "")
            modelContext.insert(favourite)
        }
    }
}

#Preview {
    if let modelContainer = try? ModelContainer(
        for: FavouriteAnime.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    ) {
        let container = AppContainer(modelContext: modelContainer.mainContext)
        let anime = AnimeDetail(id: 1, title: "Gintama°", imageURL: "https://cdn.myanimelist.net/images/anime/3/72078.jpg", score: 9.05, type: .tv, episodes: 51, startDate: "Apr 2015 - Mar 2016", members: 703187)
        AnimeDetailView(currentAnimeData: anime, favouriteRepository: container.favouriteRepository).modelContainer(modelContainer)
    } else {
        Text("Failed to initialize SwiftData")
    }
    
}
