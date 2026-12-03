import OpenAPIRuntime

typealias CarrierInfo = Components.Schemas.CarrierResponse

protocol CarrierInfoServiceProtocol {
    func getCarrierInfo(code: String, system: String?) async throws -> CarrierInfo
}

final class CarrierInfoService: APIService, CarrierInfoServiceProtocol {
    
    // MARK: - CarrierInfoServiceProtocol
    
    func getCarrierInfo(code: String, system: String? = nil) async throws -> CarrierInfo {
        let response = try await client.getCarrierInfo(query: .init(
            code: code,
            system: system
        ))
        return try response.ok.body.json
    }
}
