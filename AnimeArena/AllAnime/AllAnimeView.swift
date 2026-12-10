import SwiftUI
import SwiftData

struct AnimeRowView : View {
    let anime: AnimeDetail
    private let favouriteRepository: FavouriteAnimeRepositoryProtocol
    
    init(anime: AnimeDetail, favouriteRepository: FavouriteAnimeRepositoryProtocol) {
        self.anime = anime
        self.favouriteRepository = favouriteRepository
    }
    
    var body: some View {
        
        NavigationLink {
            AnimeDetailView(currentAnimeData: anime, favouriteRepository: favouriteRepository)
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                AsyncImage(url: URL(string: anime.imageURL!)) { phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .scaledToFit()
                    } else if phase.error != nil {
                        Image(systemName: "photo")
                            .foregroundStyle(.secondary)
                    } else {
                        ProgressView()
                    }
                }
                .frame(width: 100, height: 140)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                
                VStack(alignment: .leading) {
                    Text(anime.title ?? "")
                        .lineLimit(2)
                        .font(.headline)
                }
                .frame(width: 100)
                Spacer(minLength: 0)
            }
            .buttonStyle(.plain)
        }
    }
}

struct AnimeSearchBar: View {
    @Binding var searchText: String
    @FocusState private var isSearchFocused: Bool
    var body: some View {
        HStack{
            TextField("Enter Text", text: $searchText)
                .textFieldStyle(.plain)
                .textEditorStyle(.plain)
                .focused($isSearchFocused)
                .onChange(of: searchText) { _, newValue in
                    if newValue.isEmpty {
                        isSearchFocused = false
                    }
                }
            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(12)
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(.black, lineWidth: 1)
        }
        .padding(.horizontal, 10)
        .background(Color(.systemGray6))
    }
}

struct AnimeColView : View {
    let anime: AnimeDetail
    private let favouriteRepository: FavouriteAnimeRepositoryProtocol
    
    init(anime: AnimeDetail, favouriteRepository: FavouriteAnimeRepositoryProtocol) {
        self.anime = anime
        self.favouriteRepository = favouriteRepository
    }
    
    var body: some View {
        NavigationLink {
            AnimeDetailView(currentAnimeData: anime, favouriteRepository: favouriteRepository)
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                AsyncImage(url: URL(string: anime.imageURL!)) { phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .scaledToFit()
                    } else if phase.error != nil {
                        Image(systemName: "photo")
                            .foregroundStyle(.secondary)
                    } else {
                        ProgressView()
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 248)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(.black, lineWidth: 1)
                }
                
                Text(anime.title ?? "")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                    .frame(height: 28, alignment: .topLeading)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .buttonStyle(.plain)
    }
}


struct AllAnimeView: View {
    @State private var viewModel: AllAnimeViewModel
    private var repository: AnimeRepositoryProtocol
    private let favouriteRepository: FavouriteAnimeRepositoryProtocol
    @State var searchText: String = ""
    
    var filteredAnime: [AnimeDetail] {
        viewModel.searchAnime
    }
    
    init(viewModel: AllAnimeViewModel, repository: AnimeRepositoryProtocol, favouriteRepository: FavouriteAnimeRepositoryProtocol) {
        _viewModel = State(initialValue: viewModel)
        self.repository = repository
        self.favouriteRepository = favouriteRepository
    }
    
    let rows = [GridItem(.flexible())]
    let cols = [GridItem(.flexible(), spacing: 16),
                GridItem(.flexible(), spacing: 16)
                ]
    
    var body: some View {
        NavigationStack {
            AnimeSearchBar(searchText: $searchText)
            if !searchText.isEmpty {
                if viewModel.isSearchAnimeLoading {
                    ProgressView()
                    Spacer()
                } else if viewModel.searchAnime.isEmpty {
                    ContentUnavailableView("No Anime Found", image: "magnifyingglass")
                } else {
                    SearchResultView(filteredAnime: filteredAnime, favouriteRepository: favouriteRepository)
                }
            } else {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Top Animes")
                                .font(.headline)
                            ScrollView(.horizontal, showsIndicators: false) {
                                LazyHGrid(rows: rows, spacing: 12) {
                                    ForEach(viewModel.topAnime.enumerated(), id: \.element.id) { index ,anime in
                                        AnimeRowView(anime: anime, favouriteRepository: favouriteRepository)
                                            .onAppear {
                                                if !viewModel.topAnime.isEmpty && index >= viewModel.topAnime.count - 3 {
                                                    Task {
                                                        await viewModel.fetchAllAnime()
                                                    }
                                                }
                                            }
                                    }
                                    if viewModel.isTopAnimeLoading {
                                        ProgressView()
                                            .padding()
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 12)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Upcoming Animes")
                                .font(.headline)
                            ScrollView(.horizontal, showsIndicators: false) {
                                LazyHGrid(rows: rows, spacing: 12) {
                                    ForEach(viewModel.upcomingAnime)  { anime in
                                        AnimeRowView(anime: anime, favouriteRepository: favouriteRepository)
                                    }
                                }
                                
                            }
                        }
                        .padding(.horizontal, 12)
                        
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Current Animes")
                                .font(.headline)
                                .padding(.leading, 12)
                            
                            ScrollView {
                                LazyVGrid(columns: cols, spacing: 20) {
                                    ForEach(viewModel.currentAnime) { anime in
                                        AnimeColView(anime: anime, favouriteRepository: favouriteRepository)
                                    }
                                }
                                .padding(.horizontal, 16)
                            }
                        }
                        
                    }
                    .padding(.vertical)
                    
                }
                .navigationTitle("Anime Arena")
                .navigationBarTitleDisplayMode(.inline)
                .task {
                    async let top: Void = viewModel.fetchAllAnime()
                    async let upcoming: Void = viewModel.fetchUpcomingAnime()
                    async let current: Void = viewModel.fetchCurrentAnime()
                    await top
                    await upcoming
                    await current
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        NavigationLink {
                            FavouriteListView(repository: favouriteRepository)
                        } label: {
                            Image(systemName: "list.star")
                                .font(.title3)
                                .foregroundStyle(.red)
                        }
                    }
                }
            }
        }
        .task(id: searchText) {
            let query = searchText.trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            
            guard !query.isEmpty else {
                viewModel.searchAnime = []
                return
            }
            do {
                try? await Task.sleep(for: .milliseconds(400))
                try Task.checkCancellation()
                await viewModel.fetchSearchAnime(searchText: query)
            } catch is CancellationError {
                
            } catch {
                
            }
        }
    }
}

struct SearchResultView: View {
    let filteredAnime: [AnimeDetail]
    private let favouriteRepository: FavouriteAnimeRepositoryProtocol
    
    init(filteredAnime: [AnimeDetail], favouriteRepository: FavouriteAnimeRepositoryProtocol) {
        self.filteredAnime = filteredAnime
        self.favouriteRepository = favouriteRepository
    }
    
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(filteredAnime) { anime in
                    NavigationLink {
                        AnimeDetailView(currentAnimeData: anime, favouriteRepository: favouriteRepository)
                    } label: {
                        AnimeSearchResultRow(anime: anime)
                    }
                    .buttonStyle(.plain)
                }
            }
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
        
        AllAnimeView(
            viewModel: AllAnimeViewModel(
                repository: container.animeRepository
            ),
            repository: container.animeRepository,
            favouriteRepository: container.favouriteRepository
        )
        .modelContainer(modelContainer)
        
    } else {
        Text("Failed to initialize SwiftData")
    }
}
