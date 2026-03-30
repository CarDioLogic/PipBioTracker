import Foundation
import CoreLocation
import Combine

@MainActor
final class SpeciesOccurencesListViewModel: ObservableObject {
    @Published var items: [SpeciesOccurence] = []
    @Published var isLoading = false
    @Published var isLoadingMore = false
    @Published var errorMessage: String?

    private let service: SpeciesOccurencesService
    private let locationManager: LocationManager

    private var currentOffset = 0
    private let pageSize = 10
    private var hasMorePages = true

    private var currentLatRange: String?
    private var currentLonRange: String?
    private var currentClassKeys: [Int] = []

    init(service: SpeciesOccurencesService, locationManager: LocationManager) {
        self.service = service
        self.locationManager = locationManager
    }

    func loadSpeciesOccurences(
        latitude: String? = nil,
        longitude: String? = nil,
        radius: String? = nil,
        classKeys: [Int] = []
    ) async {
        guard let centerLatitude = latitude ?? locationManager.currentLocation.map({ "\($0.coordinate.latitude)" }),
              let centerLongitude = longitude ?? locationManager.currentLocation.map({ "\($0.coordinate.longitude)" }) else {
            errorMessage = "Location unavailable."
            return
        }

        let radiusKm = Double(radius ?? "10") ?? 10

        let box = gbifBoundingBox(
            lat: centerLatitude,
            lon: centerLongitude,
            radiusKm: radiusKm
        )
        
        currentLatRange = box.latRange
        currentLonRange = box.lonRange
        currentClassKeys = classKeys

        currentOffset = 0
        hasMorePages = true
        errorMessage = nil
        isLoading = true

        do {
            let response = try await service.fetchSpeciesOccurences(
                latitude: box.latRange,
                longitude: box.lonRange,
                classKeys: classKeys,
                offset: currentOffset,
                limit: pageSize
            )

            items = response.results
            currentOffset += response.results.count
            hasMorePages = !response.endOfRecords && !response.results.isEmpty
        } catch {
            items = []
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func loadMoreIfNeeded(currentItem: SpeciesOccurence) async {
        guard let triggerItem = items.suffix(3).first else { return }
        guard currentItem.id == triggerItem.id else { return }
        await loadMoreSpeciesOccurences()
    }

    func loadMoreSpeciesOccurences() async {
        guard !isLoading else { return }
        guard !isLoadingMore else { return }
        guard hasMorePages else { return }
        guard let latRange = currentLatRange,
              let lonRange = currentLonRange else { return }

        isLoadingMore = true
        errorMessage = nil

        do {
            let response = try await service.fetchSpeciesOccurences(
                latitude: latRange,
                longitude: lonRange,
                classKeys: currentClassKeys,
                offset: currentOffset,
                limit: pageSize
            )

            items.append(contentsOf: response.results)
            currentOffset += response.results.count
            hasMorePages = !response.endOfRecords && !response.results.isEmpty
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoadingMore = false
    }
}
