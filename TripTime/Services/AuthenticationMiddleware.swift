import Foundation
import OpenAPIRuntime
import HTTPTypes

nonisolated struct AuthenticationMiddleware: ClientMiddleware {
    
    // MARK: - Private Properties
    
    private let apiKey: String
    
    // MARK: - Initialization
    
    init(apiKey: String) {
        self.apiKey = apiKey
    }
    
    // MARK: - ClientMiddleware
    
    @concurrent func intercept(
        _ request: HTTPRequest,
        body: HTTPBody?,
        baseURL: URL,
        operationID: String,
        next: @concurrent @Sendable (HTTPRequest, HTTPBody?, URL) async throws -> (HTTPResponse, HTTPBody?)
    ) async throws -> (HTTPResponse, HTTPBody?) {
        var modifiedRequest = request
        modifiedRequest.headerFields[.authorization] = apiKey
        return try await next(modifiedRequest, body, baseURL)
    }
}
