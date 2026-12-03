import OpenAPIRuntime

typealias ThreadStations = Components.Schemas.ThreadStationsResponse

protocol RouteStationsServiceProtocol {
    func getRouteStations(uid: String, from: String?, to: String?, date: String?) async throws -> ThreadStations
}

final class RouteStationsService: APIService, RouteStationsServiceProtocol {
    
    // MARK: - RouteStationsServiceProtocol
    
    func getRouteStations(
        uid: String,
        from: String? = nil,
        to: String? = nil,
        date: String? = nil
    ) async throws -> ThreadStations {
        let response = try await client.getRouteStations(query: .init(
            uid: uid,
            from: from,
            to: to,
            date: date
        ))
        return try response.ok.body.json
    }
}
