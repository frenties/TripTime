import SwiftUI

struct CarrierListView: View {
    
    // MARK: - Properties
    
    @State private var viewModel: CarrierListViewModel
    @Environment(NavigationRouter.self) private var router
    
    // MARK: - Initialization
    
    init(
        from: String,
        to: String,
        viewModel: CarrierListViewModel? = nil
    ) {
        _viewModel = State(
            initialValue: viewModel ?? CarrierListViewModel(from: from, to: to)
        )
    }
    
    // MARK: - Body
    
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: AppConstants.UI.standardPadding) {
                Text(viewModel.routeTitle)
                    .font(.system(size: AppConstants.UI.routeTitleFontSize, weight: .bold))
                    .foregroundStyle(Color(.blackDay))
                    .padding(.horizontal, AppConstants.UI.standardPadding)
                    .padding(.top, AppConstants.UI.standardPadding)
                
                contentSection
            }
            
            filterButton
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.whiteUniversal))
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
    
    @ViewBuilder
    private var contentSection: some View {
        if viewModel.trips.isEmpty {
            VStack {
                Spacer()
                Text(AppConstants.Strings.tripsNotFound)
                    .font(.system(size: AppConstants.UI.emptyStateFontSize, weight: .bold))
                    .foregroundStyle(Color(.blackDay))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, AppConstants.UI.standardPadding)
                Spacer()
            }
            .frame(maxWidth: .infinity)
            .padding(.bottom, AppConstants.UI.listBottomInset)
        } else {
            ScrollView {
                LazyVStack(spacing: AppConstants.UI.tripCardSpacing) {
                    ForEach(viewModel.trips) { trip in
                        Button {
                            router.push(.carrierInfo(carrierName: trip.carrierName))
                        } label: {
                            TripRowView(trip: trip)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, AppConstants.UI.standardPadding)
                .padding(.bottom, AppConstants.UI.listBottomInset)
            }
        }
    }
    
    private var filterButton: some View {
        Button {
            router.push(.filters(currentFilter: viewModel.currentFilter))
        } label: {
            HStack(spacing: AppConstants.UI.filterButtonIndicatorSpacing) {
                Text(AppConstants.Strings.filterTimeButtonTitle)
                    .font(.headline)
                    .foregroundStyle(Color.white)
                
                if viewModel.hasActiveFilters {
                    Circle()
                        .fill(Color(.redUniversal))
                        .frame(
                            width: AppConstants.UI.filterIndicatorSize,
                            height: AppConstants.UI.filterIndicatorSize
                        )
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: AppConstants.UI.filterButtonHeight)
            .background(Color(.blueUniversal))
            .clipShape(RoundedRectangle(cornerRadius: AppConstants.UI.findButtonRadius))
        }
        .padding(.horizontal, AppConstants.UI.standardPadding)
        .padding(.bottom, AppConstants.UI.filterButtonBottomPadding)
    }
}

// MARK: - Preview

#Preview("С рейсами") {
    NavigationStack {
        CarrierListView(
            from: "Москва (Ярославский вокзал)",
            to: "Санкт Петербург (Балтийский вокзал)"
        )
        .environment(NavigationRouter())
    }
}

#Preview("Вариантов нет") {
    let vm = CarrierListViewModel(
        from: "Москва (Ярославский вокзал)",
        to: "Санкт Петербург (Балтийский вокзал)",
        trips: []
    )
    return NavigationStack {
        CarrierListView(
            from: "Москва (Ярославский вокзал)",
            to: "Санкт Петербург (Балтийский вокзал)",
            viewModel: vm
        )
        .environment(NavigationRouter())
    }
}
