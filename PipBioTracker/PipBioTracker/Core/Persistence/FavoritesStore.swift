import Foundation
import Combine

final class FavoritesStore: ObservableObject {
    @Published var favorites: [FavoriteSpeciesOccurrence] = []

    func isFavorite(_ occurrence: SpeciesOccurence) -> Bool {
        favorites.contains(where: { $0.id == occurrence.id })
    }

    func add(_ occurrence: SpeciesOccurence) {
        guard !isFavorite(occurrence) else { return }

        let item = FavoriteSpeciesOccurrence(
            id: occurrence.id,
            scientificName: occurrence.scientificName,
            genericName: occurrence.genericName,
            year: occurrence.year,
            month: occurrence.month,
            day: occurrence.day,
            stillImageURL: occurrence.stillImageURLs.first
        )

        favorites.append(item)
    }

    func remove(_ occurrence: SpeciesOccurence) {
        favorites.removeAll { $0.id == occurrence.id }
    }

    func toggle(_ occurrence: SpeciesOccurence) {
        if isFavorite(occurrence) {
            remove(occurrence)
        } else {
            add(occurrence)
        }
    }
}
