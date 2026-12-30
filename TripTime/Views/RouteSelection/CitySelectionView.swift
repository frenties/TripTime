import SwiftUI

struct CitySelectionView: View {
    
    // MARK: - Properties
    
    @State private var viewModel: CitySelectionViewModel
    @Environment(NavigationRouter.self) private var router
    
    private let direction: RouteDirection
    
    // MARK: - Initialization
    
    init(
        direction: RouteDirection,
        viewModel: CitySelectionViewModel? = nil
    ) {
        self.direction = direction
        _viewModel = State(initialValue: viewModel ?? CitySelectionViewModel())
    }
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: .zero) {
            SearchBarView(text: $viewModel.searchText)
                .padding(.horizontal, AppConstants.UI.standardPadding)
                .padding(.vertical, AppConstants.UI.searchBarHorizontalPadding)
            
            if viewModel.filteredCities.isEmpty {
                emptyStateView
            } else {
                citiesList
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.whiteUniversal))
        .navigationTitle(AppConstants.Strings.citySelectionTitle)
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
    
    private var citiesList: some View {
        ScrollView {
            LazyVStack(spacing: .zero) {
                ForEach(viewModel.filteredCities) { city in
                    Button {
                        router.push(.stationSelection(city: city, direction: direction))
                    } label: {
                        HStack {
                            Text(city.title)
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
            Text(AppConstants.Strings.cityNotFound)
                .font(.system(size: AppConstants.UI.emptyStateFontSize, weight: .bold))
                .foregroundStyle(Color(.blackDay))
            Spacer()
        }
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        CitySelectionView(direction: .from)
            .environment(NavigationRouter())
    }
}
