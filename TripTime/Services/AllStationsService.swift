import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

typealias AllStations = Components.Schemas.AllStationsResponse

protocol AllStationsServiceProtocol {
    func getAllStations() async throws -> AllStations
}

final class AllStationsService: AllStationsServiceProtocol {

    // MARK: - Private Properties
    private let client: Client
    private let apikey: String

    // MARK: - Initialization
    init(client: Client, apikey: String) {
        self.client = client
        self.apikey = apikey
    }

    // MARK: - AllStationsServiceProtocol
    func getAllStations() async throws -> AllStations {
        let response = try await client.getAllStations(query: .init(
            apikey: apikey
        ))
        let responseBody = try response.ok.body.text_html_charset_utf_hyphen_8
        let fullData = try await Data(
            collecting: responseBody,
            upTo: AppConstants.Network.maxStationsResponseSize
        )
        return try JSONDecoder().decode(AllStations.self, from: fullData)
    }
}
