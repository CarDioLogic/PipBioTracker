import SwiftUI

struct RootNavigationView: View {
    @ObservedObject var viewModel: SpeciesOccurencesListViewModel
    @ObservedObject var locationManager: LocationManager
    @ObservedObject var favoritesStore: FavoritesStore
    let service: SpeciesOccurencesService

    var body: some View {
        TabView {
            SpeciesOccurrencesScreen(
                viewModel: viewModel,
                locationManager: locationManager,
                favoritesStore: favoritesStore,
                service: service
            )
            .tabItem {
                Label("Occurrences", systemImage: "leaf")
            }

            SpeciesOccurencesFavoritesList(
                favoritesStore: favoritesStore,
                service: service
            )
            .tabItem {
                Label("Favorites", systemImage: "star")
            }
        }
    }
}
