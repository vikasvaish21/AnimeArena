import SwiftUI
import SwiftData

@main
struct AnimeArenaApp: App {
    private let modelContainer: ModelContainer
    private let container: AppContainer
    
    init() {
        do {
            let modelContainer = try ModelContainer(
                for: FavouriteAnime.self
            )
            
            self.modelContainer = modelContainer
            
            self.container = AppContainer(
                modelContext: modelContainer.mainContext
            )
            
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            AllAnimeView(viewModel: AllAnimeViewModel(repository: container.animeRepository), repository: container.animeRepository, favouriteRepository: container.favouriteRepository)
        }
        .modelContainer(modelContainer)
    }
}
