import OpenAPIRuntime

typealias Segments = Components.Schemas.Segments

protocol SearchSegmentsServiceProtocol {
    func getSchedualBetweenStations(from: String, to: String, date: String?) async throws -> Segments
}

final class SearchSegmentsService: APIService, SearchSegmentsServiceProtocol {
    
    // MARK: - SearchSegmentsServiceProtocol
    
    func getSchedualBetweenStations(from: String, to: String, date: String? = nil) async throws -> Segments {
        let response = try await client.getSchedualBetweenStations(query: .init(
            from: from,
            to: to,
            date: date
        ))
        return try response.ok.body.json
    }
}
