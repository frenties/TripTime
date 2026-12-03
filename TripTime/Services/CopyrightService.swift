import OpenAPIRuntime

typealias Copyright = Components.Schemas.CopyrightResponse

protocol CopyrightServiceProtocol {
    func getCopyright() async throws -> Copyright
}

final class CopyrightService: APIService, CopyrightServiceProtocol {
    
    // MARK: - CopyrightServiceProtocol
    
    func getCopyright() async throws -> Copyright {
        let response = try await client.getCopyright(query: .init(
        ))
        return try response.ok.body.json
    }
}
