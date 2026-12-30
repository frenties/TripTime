import SwiftUI

struct ContentView: View {
    
    // MARK: - Private Types
    
    private enum AppTab: Hashable {
        case schedule
        case settings
    }
    
    // MARK: - State
    
    @State private var selectedTab: AppTab = .schedule
    @State private var router = NavigationRouter()
    @State private var mainViewModel = MainViewModel()
    @State private var carrierListViewModel: CarrierListViewModel?
    
    // MARK: - Body
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack(path: $router.path) {
                MainView(viewModel: mainViewModel)
                    .navigationDestination(for: AppRoute.self) { route in
                        switch route {
                        case .citySelection(let direction):
                            CitySelectionView(direction: direction)
                            
                        case .stationSelection(let city, let direction):
                            StationSelectionView(
                                city: city,
                                direction: direction
                            ) { selectedCity, selectedStation, routeDirection in
                                mainViewModel.selectStation(
                                    selectedStation,
                                    in: selectedCity,
                                    for: routeDirection
                                )
                            }
                            
                        case .carrierList(let from, let to):
                            let viewModel = carrierListViewModel(from: from, to: to)
                            CarrierListView(from: from, to: to, viewModel: viewModel)
                            
                        case .filters(let currentFilter):
                            FilterView(initialFilter: currentFilter) { appliedFilter in
                                carrierListViewModel?.applyFilter(appliedFilter)
                            }
                            
                        case .carrierInfo(let carrierName):
                            CarrierInfoView(carrierName: carrierName)
                        }
                    }
            }
            .environment(router)
            .tabItem {
                tabIcon(.scheduleIcon, isSelected: selectedTab == .schedule)
            }
            .tag(AppTab.schedule)
            
            Text(AppConstants.Strings.settingsTitle)
                .font(.system(size: AppConstants.UI.routeTitleFontSize, weight: .bold))
                .foregroundStyle(Color(.blackDay))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(.whiteUniversal))
                .tabItem {
                    tabIcon(.settingsIcon, isSelected: selectedTab == .settings)
                }
                .tag(AppTab.settings)
        }
    }
    
    // MARK: - Private Methods
    
    private func carrierListViewModel(from: String, to: String) -> CarrierListViewModel {
        let expectedTitle = from + AppConstants.Strings.routeArrow + to
        if let existing = carrierListViewModel, existing.routeTitle == expectedTitle {
            return existing
        }
        let created = CarrierListViewModel(from: from, to: to)
        carrierListViewModel = created
        return created
    }
    
    private func tabIcon(_ resource: ImageResource, isSelected: Bool) -> Image {
        let color = UIColor(isSelected ? Color(.blackDay) : Color(.grayUniversal))
        let tintedImage = UIImage(resource: resource)
            .withTintColor(color, renderingMode: .alwaysOriginal)
        return Image(uiImage: tintedImage)
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
