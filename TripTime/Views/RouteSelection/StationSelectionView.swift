import SwiftUI

struct StationSelectionView: View {
    
    // MARK: - Properties
    
    @State private var viewModel: StationSelectionViewModel
    @Environment(NavigationRouter.self) private var router
    
    private let city: City
    private let direction: RouteDirection
    private let onSelectStation: (City, Station, RouteDirection) -> Void
    
    // MARK: - Initialization
    
    init(
        city: City,
        direction: RouteDirection,
        onSelectStation: @escaping (City, Station, RouteDirection) -> Void
    ) {
        self.city = city
        self.direction = direction
        self.onSelectStation = onSelectStation
        _viewModel = State(initialValue: StationSelectionViewModel(stations: city.stations))
    }
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: .zero) {
            SearchBarView(text: $viewModel.searchText)
                .padding(.horizontal, AppConstants.UI.standardPadding)
                .padding(.vertical, AppConstants.UI.searchBarHorizontalPadding)
            
            if viewModel.filteredStations.isEmpty {
                emptyStateView
            } else {
                stationsList
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.whiteUniversal))
        .navigationTitle(AppConstants.Strings.stationSelectionTitle)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    router.pop()
                } label: {
                    Image(AppConstants.SystemIcons.chevronLeft)
                        .foregroundStyle(Color(.blackDay))
                }
            }
        }
        .toolbar(.hidden, for: .tabBar)
    }
    
    // MARK: - Subviews
    
    private var stationsList: some View {
        ScrollView {
            LazyVStack(spacing: .zero) {
                ForEach(viewModel.filteredStations) { station in
                    Button {
                        onSelectStation(city, station, direction)
                        router.popToRoot()
                    } label: {
                        HStack {
                            Text(station.title)
                                .foregroundStyle(Color(.blackDay))
                            Spacer()
                            Image(AppConstants.SystemIcons.chevronRight)
                                .font(.system(size: AppConstants.UI.chevronFontSize, weight: .semibold))
                                .foregroundStyle(Color(.blackDay))
                        }
                        .padding(.horizontal, AppConstants.UI.standardPadding)
                        .frame(height: AppConstants.UI.listRowHeight)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack {
            Spacer()
            Text(AppConstants.Strings.stationNotFound)
                .font(.system(size: AppConstants.UI.emptyStateFontSize, weight: .bold))
                .foregroundStyle(Color(.blackDay))
            Spacer()
        }
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        StationSelectionView(
            city: City.mockCities[0],
            direction: .from
        ) { _, _, _ in }
            .environment(NavigationRouter())
    }
}
