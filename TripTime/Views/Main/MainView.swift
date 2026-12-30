import SwiftUI

struct MainView: View {
    
    // MARK: - Properties
    
    @State private var viewModel: MainViewModel
    @State private var swapRotation: Double = .zero
    @Environment(NavigationRouter.self) private var router
    
    // MARK: - Initialization
    
    init(viewModel: MainViewModel? = nil) {
        _viewModel = State(initialValue: viewModel ?? MainViewModel())
    }
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: AppConstants.UI.standardPadding) {
            storiesPlaceholder
            
            routeCard
            
            if viewModel.canSearch {
                findButton
            }
            
            Spacer()
        }
        
        .padding(.horizontal, AppConstants.UI.standardPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.whiteUniversal))
        .animation(.default, value: viewModel.canSearch)
    }
    
    // MARK: - Subviews
    
    private var storiesPlaceholder: some View {
        ZStack {
            RoundedRectangle(cornerRadius: AppConstants.UI.storiesPlaceholderRadius)
                .fill(Color(.grayUniversal).opacity(AppConstants.UI.storiesPlaceholderOpacity))
            
            Text(AppConstants.Strings.storiesPlaceholderTitle)
                .font(.subheadline)
                .foregroundStyle(Color(.grayUniversal))
        }
        .frame(height: AppConstants.UI.storiesHeight)
        .padding(.top, AppConstants.UI.standardPadding)
    }
    
    private var routeCard: some View {
        HStack(spacing: AppConstants.UI.standardPadding) {
            VStack(spacing: .zero) {
                stationButton(
                    text: viewModel.fromStationTitle,
                    placeholder: AppConstants.Strings.fromPlaceholder
                ) {
                    router.push(.citySelection(direction: .from))
                }
                stationButton(
                    text: viewModel.toStationTitle,
                    placeholder: AppConstants.Strings.toPlaceholder
                ) {
                    router.push(.citySelection(direction: .to))
                }
            }
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: AppConstants.UI.innerRadius))
            
            Button {
                withAnimation(.spring) {
                    swapRotation += AppConstants.UI.swapRotationAngle
                }
                viewModel.swapStations()
            } label: {
                Image(.changeIcon)
                    .renderingMode(.template)
                    .foregroundStyle(Color(.blueUniversal))
                    .rotationEffect(.degrees(swapRotation))
                    .frame(width: AppConstants.UI.swapButtonSize, height: AppConstants.UI.swapButtonSize)
                    .background(Color.white)
                    .clipShape(Circle())
            }
        }
        .padding(AppConstants.UI.standardPadding)
        .background(Color(.blueUniversal))
        .clipShape(RoundedRectangle(cornerRadius: AppConstants.UI.cardRadius))
    }
    
    private func stationButton(text: String, placeholder: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(text.isEmpty ? placeholder : text)
                .foregroundStyle(
                    text.isEmpty
                    ? Color(.grayUniversal)
                    : Color(.blackUniversal)
                )
                .lineLimit(AppConstants.UI.stationLineLimit)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, AppConstants.UI.standardPadding)
                .padding(.vertical, AppConstants.UI.stationVerticalPadding)
                .frame(height: AppConstants.UI.stationRowHeight)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
    
    private var findButton: some View {
        Button {
            router.push(
                .carrierList(
                    from: viewModel.fromStationTitle,
                    to: viewModel.toStationTitle
                )
            )
        } label: {
            Text(AppConstants.Strings.findButtonTitle)
                .font(.headline)
                .foregroundStyle(Color.white)
                .frame(width: AppConstants.UI.findButtonSize.width, height: AppConstants.UI.findButtonSize.height)
                .background(Color(.blueUniversal))
                .clipShape(RoundedRectangle(cornerRadius: AppConstants.UI.findButtonRadius))
        }
    }
}

// MARK: - Preview

#Preview("Пустой экран") {
    MainView()
        .environment(NavigationRouter())
}

#Preview("Заполненный экран") {
    let vm = MainViewModel()
    if let moscow = City.mockCities.first,
       let moscowStation = moscow.stations.first,
       let spb = City.mockCities.dropFirst().first,
       let spbStation = spb.stations.first {
        vm.selectStation(moscowStation, in: moscow, for: .from)
        vm.selectStation(spbStation, in: spb, for: .to)
    }
    return MainView(viewModel: vm)
        .environment(NavigationRouter())
}
