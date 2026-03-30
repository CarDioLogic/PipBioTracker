import Foundation

struct FavoriteSpeciesOccurrence: Identifiable, Hashable {
    let id: Int
    let scientificName: String
    let genericName: String?
    let year: Int
    let month: Int
    let day: Int
    let stillImageURL: String?
}
