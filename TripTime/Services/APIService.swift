import OpenAPIRuntime

class APIService {
    
    // MARK: - Internal Properties
    
    let client: Client
    
    // MARK: - Initialization
    
    init(client: Client) {
        self.client = client
    }
}
