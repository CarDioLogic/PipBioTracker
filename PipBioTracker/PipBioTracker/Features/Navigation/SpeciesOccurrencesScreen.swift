import SwiftUI

struct SpeciesOccurrencesScreen: View {
    @StateObject private var filter = SpeciesOccurencesFilter()

    @ObservedObject var viewModel: SpeciesOccurencesListViewModel
    @ObservedObject var locationManager: LocationManager
    @ObservedObject var favoritesStore: FavoritesStore
    let service: SpeciesOccurencesService

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                SpeciesOccurrencesFilterView(
                    model: filter,
                    viewModel: viewModel,
                    locationManager: locationManager
                )
                SpeciesOccurrencesListView(
                    viewModel: viewModel,
                    favoritesStore: favoritesStore,
                    service: service
                )
            }
            .navigationTitle("Occurrences")
        }
    }
}
