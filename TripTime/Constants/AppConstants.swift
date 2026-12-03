import Foundation

enum AppConstants {
    
    // MARK: - Network
    enum Network {
        static let maxStationsResponseSize = 50 * 1024 * 1024
    }
    
    // MARK: - Logging
    enum Logging {
        static let defaultSubsystem = "com.triptime.app"
        static let networkTestCategory = "NetworkTest"
    }
    
    // MARK: - UI
    enum UI {
        static let defaultStackSpacing: CGFloat = 12
    }
}
