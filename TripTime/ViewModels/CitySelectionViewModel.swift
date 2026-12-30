import Foundation

@MainActor
protocol CitySelectionViewModelProtocol: AnyObject {
    var searchText: String { get set }
    var filteredCities: [City] { get }
}

@Observable
final class CitySelectionViewModel: CitySelectionViewModelProtocol {
    
    // MARK: - Public Properties
    
    var searchText = ""
    
    // MARK: - Private Properties
    
    private let cities: [City]
    
    // MARK: - Initialization
    
    init(cities: [City] = City.mockCities) {
        self.cities = cities
    }
    
    // MARK: - Computed Properties
    
    var filteredCities: [City] {
        guard !searchText.isEmpty else { return cities }
        return cities.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }
}
