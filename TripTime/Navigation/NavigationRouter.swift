import SwiftUI

enum AppRoute: Hashable {
    case citySelection(direction: RouteDirection)
    case stationSelection(city: City, direction: RouteDirection)
    case carrierList(from: String, to: String)
    case filters(currentFilter: TripFilter)
    case carrierInfo(carrierName: String)
}

@Observable
final class NavigationRouter {
    
    // MARK: - Public Properties
    
    var path = NavigationPath()
    
    // MARK: - Public Methods
    
    func push(_ route: AppRoute) {
        path.append(route)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
