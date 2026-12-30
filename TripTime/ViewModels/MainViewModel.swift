import Foundation

@MainActor
protocol MainViewModelProtocol: AnyObject {
    var fromStationTitle: String { get }
    var toStationTitle: String { get }
    var fromSelection: (city: City, station: Station)? { get }
    var toSelection: (city: City, station: Station)? { get }
    var canSearch: Bool { get }
    
    func swapStations()
    func selectStation(_ station: Station, in city: City, for direction: RouteDirection)
}

@Observable
final class MainViewModel: MainViewModelProtocol {
    
    // MARK: - Public Properties
    
    private(set) var fromSelection: (city: City, station: Station)?
    private(set) var toSelection: (city: City, station: Station)?
    
    // MARK: - Computed Properties
    
    var fromStationTitle: String {
        guard let fromSelection else { return "" }
        return "\(fromSelection.city.title) (\(fromSelection.station.title))"
    }
    
    var toStationTitle: String {
        guard let toSelection else { return "" }
        return "\(toSelection.city.title) (\(toSelection.station.title))"
    }
    
    var canSearch: Bool {
        fromSelection != nil && toSelection != nil
    }
    
    // MARK: - Public Methods
    
    func swapStations() {
        swap(&fromSelection, &toSelection)
    }
    
    func selectStation(_ station: Station, in city: City, for direction: RouteDirection) {
        switch direction {
        case .from:
            fromSelection = (city, station)
        case .to:
            toSelection = (city, station)
        }
    }
}
