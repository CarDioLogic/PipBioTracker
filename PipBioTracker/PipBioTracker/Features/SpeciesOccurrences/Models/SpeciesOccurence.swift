import Foundation

struct SpeciesOccurence: Identifiable, Decodable {
    let key: Int
    let scientificName: String
    let genericName: String?
    let kingdom: String?
    let phylum: String?
    let order: String?
    let family: String?
    let genus: String?
    let decimalLatitude: Double?
    let decimalLongitude: Double?
    let eventDate: String?
    let year: Int
    let month: Int
    let day: Int
    let media: [Reference]?

    var id: Int { key }

    var stillImageReferences: [Reference] {
        media?.filter { $0.type?.lowercased() == "stillimage" } ?? []
    }

    var stillImageURLs: [String] {
        stillImageReferences.compactMap(\.identifier)
    }
}
