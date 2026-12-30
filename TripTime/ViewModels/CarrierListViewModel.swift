import Foundation

@MainActor
protocol CarrierListViewModelProtocol: AnyObject {
    var routeTitle: String { get }
    var trips: [Trip] { get }
    var currentFilter: TripFilter { get }
    var hasActiveFilters: Bool { get }
    
    func applyFilter(_ filter: TripFilter)
}

@Observable
final class CarrierListViewModel: CarrierListViewModelProtocol {
    
    // MARK: - Public Properties
    
    let routeTitle: String
    private(set) var currentFilter = TripFilter()
    
    // MARK: - Private Properties
    
    private let allTrips: [Trip]
    
    // MARK: - Computed Properties
    
    var hasActiveFilters: Bool {
        !currentFilter.isEmpty
    }
    
    var trips: [Trip] {
        allTrips.filter { trip in
            let matchesTransfer: Bool
            if let showTransfers = currentFilter.showTransfers {
                let hasTransfer = trip.transferInfo != nil
                matchesTransfer = showTransfers ? hasTransfer : !hasTransfer
            } else {
                matchesTransfer = true
            }
            
            let matchesTime: Bool
            if currentFilter.selectedTimeSlots.isEmpty {
                matchesTime = true
            } else if let hour = Int(trip.departureTime.prefix(2)) {
                matchesTime = currentFilter.selectedTimeSlots.contains { $0.matches(hour: hour) }
            } else {
                matchesTime = false
            }
            
            return matchesTransfer && matchesTime
        }
    }
    
    // MARK: - Initialization
    
    init(from: String, to: String, trips: [Trip] = Trip.mockTrips) {
        self.routeTitle = from + AppConstants.Strings.routeArrow + to
        self.allTrips = trips
    }
    
    // MARK: - Public Methods
    
    func applyFilter(_ filter: TripFilter) {
        currentFilter = filter
    }
}
