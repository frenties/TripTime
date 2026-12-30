import Foundation

@MainActor
protocol FilterViewModelProtocol: AnyObject {
    var filter: TripFilter { get }
    var isApplyButtonVisible: Bool { get }
    
    func toggleTimeSlot(_ slot: DepartureTimeSlot)
    func selectTransfers(_ showTransfers: Bool)
}

@Observable
final class FilterViewModel: FilterViewModelProtocol {
    
    // MARK: - Public Properties
    
    private(set) var filter: TripFilter
    
    // MARK: - Computed Properties
    
    var isApplyButtonVisible: Bool {
        !filter.isEmpty
    }
    
    // MARK: - Initialization
    
    init(initialFilter: TripFilter = TripFilter()) {
        self.filter = initialFilter
    }
    
    // MARK: - Public Methods
    
    func toggleTimeSlot(_ slot: DepartureTimeSlot) {
        if filter.selectedTimeSlots.contains(slot) {
            filter.selectedTimeSlots.remove(slot)
        } else {
            filter.selectedTimeSlots.insert(slot)
        }
    }
    
    func selectTransfers(_ showTransfers: Bool) {
        filter.showTransfers = showTransfers
    }
}
