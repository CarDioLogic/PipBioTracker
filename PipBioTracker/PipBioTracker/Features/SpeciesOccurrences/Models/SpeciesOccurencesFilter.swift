import Foundation
import CoreLocation
import Combine

@MainActor
final class SpeciesOccurencesFilter: ObservableObject {
    @Published var latitude: String = ""
    @Published var longitude: String = ""
    @Published var radius: Double = 10
    @Published var selectedClasses: Set<SpeciesClassFilter> = []

    private var defaultLatitude: String = ""
    private var defaultLongitude: String = ""
    private let defaultRadius: Double = 10

    var canReset: Bool {
        latitude != defaultLatitude ||
        longitude != defaultLongitude ||
        radius != defaultRadius ||
        !selectedClasses.isEmpty
    }

    var latitudeError: String? {
        validateLatitude(latitude)
    }

    var longitudeError: String? {
        validateLongitude(longitude)
    }

    var isValid: Bool {
        latitudeError == nil && longitudeError == nil
    }

    func setCurrentLocation(_ location: CLLocation) {
        let lat = String(format: "%.6f", location.coordinate.latitude)
        let lon = String(format: "%.6f", location.coordinate.longitude)

        defaultLatitude = lat
        defaultLongitude = lon

        if latitude.isEmpty {
            latitude = lat
        }

        if longitude.isEmpty {
            longitude = lon
        }

        if radius == 0 {
            radius = defaultRadius
        }
    }

    func resetToCurrentLocation() {
        latitude = defaultLatitude
        longitude = defaultLongitude
        radius = defaultRadius
        selectedClasses.removeAll()
    }

    func toggleClass(_ speciesClass: SpeciesClassFilter) {
        if selectedClasses.contains(speciesClass) {
            selectedClasses.remove(speciesClass)
        } else {
            selectedClasses.insert(speciesClass)
        }
    }

    private func validateLatitude(_ value: String) -> String? {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmed.isEmpty else {
            return "Latitude is required."
        }

        guard let number = Double(trimmed) else {
            return "Latitude must be a decimal number."
        }

        guard (-90.0...90.0).contains(number) else {
            return "Latitude must be between -90 and 90."
        }

        return nil
    }

    private func validateLongitude(_ value: String) -> String? {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmed.isEmpty else {
            return "Longitude is required."
        }

        guard let number = Double(trimmed) else {
            return "Longitude must be a decimal number."
        }

        guard (-180.0...180.0).contains(number) else {
            return "Longitude must be between -180 and 180."
        }

        return nil
    }
}
