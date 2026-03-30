import Foundation

final class SpeciesOccurencesService {
    
    private let apiClient: APIClient
    
    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }
    
    func fetchSpeciesOccurences(
        latitude: String,
        longitude: String,
        classKeys: [Int] = [],
        offset: Int = 0,
        limit: Int = 10
    ) async throws -> SpeciesOccurencesResponse {
        
        var queryItems: [URLQueryItem] = [
            URLQueryItem(name: "decimalLatitude", value: latitude),
            URLQueryItem(name: "decimalLongitude", value: longitude),
            URLQueryItem(name: "limit", value: "\(limit)"),
            URLQueryItem(name: "offset", value: "\(offset)"),
            URLQueryItem(name: "sortBy", value: "eventDate"),
            URLQueryItem(name: "sortOrder", value: "desc")
        ]

        queryItems.append(contentsOf: classKeys.map {
            URLQueryItem(name: "classKey", value: "\($0)")
        })
        
        let endpoint = Endpoint(
            path: "/occurrence/search",
            queryItems: queryItems
        )
        
        return try await apiClient.request(endpoint)
    }
    
    func fetchSpeciesOccurence(key: Int) async throws -> SpeciesOccurence {
        let endpoint = Endpoint(
            path: "/occurrence/\(key)",
            queryItems: []
        )
        
        return try await apiClient.request(endpoint)
    }
}
