import Foundation

enum SpeciesClassFilter: String, CaseIterable, Identifiable, Hashable {
    case mammals
    case birds
    case reptiles
    case amphibians
    case insects
    case arachnids

    var id: Int { classKey }

    var classKey: Int {
        switch self {
        case .mammals: return 359
        case .birds: return 212
        case .reptiles: return 358
        case .amphibians: return 131
        case .insects: return 216
        case .arachnids: return 367
        }
    }

    var title: String {
        switch self {
        case .mammals: return "Mammals"
        case .birds: return "Birds"
        case .reptiles: return "Reptiles"
        case .amphibians: return "Amphibians"
        case .insects: return "Insects"
        case .arachnids: return "Spiders"
        }
    }

    var iconName: String {
        switch self {
        case .mammals: return "pawprint.fill"
        case .birds: return "bird"
        case .reptiles: return "tortoise.fill"
        case .amphibians: return "drop.fill"
        case .insects: return "ladybug.fill"
        case .arachnids: return "ant.fill"
        }
    }
}
