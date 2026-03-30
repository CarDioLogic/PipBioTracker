import Foundation
import Combine

@MainActor
final class SpeciesOccurenceDetailViewModel: ObservableObject {
    @Published var item: SpeciesOccurence?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service: SpeciesOccurencesService

    init(service: SpeciesOccurencesService) {
        self.service = service
    }

    func load(key: Int) async {
        isLoading = true
        errorMessage = nil

        do {
            item = try await service.fetchSpeciesOccurence(key: key)
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
