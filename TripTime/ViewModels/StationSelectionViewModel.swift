import Foundation

@MainActor
protocol StationSelectionViewModelProtocol: AnyObject {
    var searchText: String { get set }
    var filteredStations: [Station] { get }
}

@Observable
final class StationSelectionViewModel: StationSelectionViewModelProtocol {
    
    // MARK: - Public Properties
    
    var searchText = ""
    
    // MARK: - Private Properties
    
    private let stations: [Station]
    
    // MARK: - Initialization
    
    init(stations: [Station]) {
        self.stations = stations
    }
    
    // MARK: - Computed Properties
    
    var filteredStations: [Station] {
        guard !searchText.isEmpty else { return stations }
        return stations.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }
}
