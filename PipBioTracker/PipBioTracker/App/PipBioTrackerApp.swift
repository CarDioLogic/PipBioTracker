import SwiftUI

@main
struct MyAPIAppApp: App {
    @StateObject private var gbifViewModel: SpeciesOccurencesListViewModel
    @StateObject private var locationManager: LocationManager
    @StateObject private var favoritesStore = FavoritesStore()

    private let gbifService: SpeciesOccurencesService

    init() {
        let locationManager = LocationManager()
        let gbifApiClient = APIClient(baseURL: Constants.gbifBaseUrl)
        let gbifService = SpeciesOccurencesService(apiClient: gbifApiClient)

        self.gbifService = gbifService

        _locationManager = StateObject(wrappedValue: locationManager)

        _gbifViewModel = StateObject(
            wrappedValue: SpeciesOccurencesListViewModel(
                service: gbifService,
                locationManager: locationManager
            )
        )
    }

    var body: some Scene {
        WindowGroup {
            RootNavigationView(
                viewModel: gbifViewModel,
                locationManager: locationManager,
                favoritesStore: favoritesStore,
                service: gbifService
            )
        }
    }
}
