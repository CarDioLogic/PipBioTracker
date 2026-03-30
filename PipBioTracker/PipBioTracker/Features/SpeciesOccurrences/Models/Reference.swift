import Foundation

struct Reference: Decodable, Identifiable {
    let type: String?
    let format: String?
    let references: String?
    let created: String?
    let creator: String?
    let publisher: String?
    let license: String?
    let rightsHolder: String?
    let identifier: String?

    var id: String { identifier ?? UUID().uuidString }
}
