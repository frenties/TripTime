import Foundation
import OpenAPIRuntime

typealias AllStations = Components.Schemas.AllStationsResponse

protocol AllStationsServiceProtocol {
    func getAllStations() async throws -> AllStations
}

final class AllStationsService: APIService, AllStationsServiceProtocol {
    
    // MARK: - AllStationsServiceProtocol
    
    func getAllStations() async throws -> AllStations {
        let response = try await client.getAllStations(query: .init(
            
        ))
        let responseBody = try response.ok.body.text_html_charset_utf_hyphen_8
        let fullData = try await Data(
            collecting: responseBody,
            upTo: AppConstants.Network.maxStationsResponseSize
        )
        return try JSONDecoder().decode(AllStations.self, from: fullData)
    }
}
