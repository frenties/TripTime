import SwiftUI

struct FilterView: View {
    
    // MARK: - Properties
    
    @State private var viewModel: FilterViewModel
    @Environment(NavigationRouter.self) private var router
    
    private let onApply: (TripFilter) -> Void
    
    // MARK: - Initialization
    
    init(
        initialFilter: TripFilter = TripFilter(),
        onApply: @escaping (TripFilter) -> Void
    ) {
        _viewModel = State(initialValue: FilterViewModel(initialFilter: initialFilter))
        self.onApply = onApply
    }
    
    // MARK: - Body
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: AppConstants.UI.filterSectionSpacing) {
                    departureTimeSection
                    transfersSection
                }
                .padding(.horizontal, AppConstants.UI.standardPadding)
                .padding(.top, AppConstants.UI.standardPadding)
                .padding(.bottom, AppConstants.UI.listBottomInset)
            }
            
            if viewModel.isApplyButtonVisible {
                applyButton
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.whiteUniversal))
        .animation(.default, value: viewModel.isApplyButtonVisible)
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
    
    private var departureTimeSection: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text(AppConstants.Strings.departureTimeTitle)
                .font(.system(size: AppConstants.UI.routeTitleFontSize, weight: .bold))
                .foregroundStyle(Color(.blackDay))
                .padding(.bottom, AppConstants.UI.filterSectionSpacing)
            
            ForEach(DepartureTimeSlot.allCases) { slot in
                let isSelected = viewModel.filter.selectedTimeSlots.contains(slot)
                Button {
                    viewModel.toggleTimeSlot(slot)
                } label: {
                    HStack {
                        Text(slot.title)
                            .font(.system(size: AppConstants.UI.filterOptionFontSize, weight: .regular))
                            .foregroundStyle(Color(.blackDay))
                        
                        Spacer()
                        
                        checkboxView(isSelected: isSelected)
                    }
                    .frame(height: AppConstants.UI.filterOptionHeight)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
    }
    
    private var transfersSection: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text(AppConstants.Strings.showTransfersTitle)
                .font(.system(size: AppConstants.UI.routeTitleFontSize, weight: .bold))
                .foregroundStyle(Color(.blackDay))
                .padding(.bottom, AppConstants.UI.filterSectionSpacing)
            
            transferOptionRow(
                title: AppConstants.Strings.yesOption,
                isSelected: viewModel.filter.showTransfers == true
            ) {
                viewModel.selectTransfers(true)
            }
            
            transferOptionRow(
                title: AppConstants.Strings.noOption,
                isSelected: viewModel.filter.showTransfers == false
            ) {
                viewModel.selectTransfers(false)
            }
        }
    }
    
    private func transferOptionRow(
        title: String,
        isSelected: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.system(size: AppConstants.UI.filterOptionFontSize, weight: .regular))
                    .foregroundStyle(Color(.blackDay))
                
                Spacer()
                
                radioButtonView(isSelected: isSelected)
            }
            .frame(height: AppConstants.UI.filterOptionHeight)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
    
    private func checkboxView(isSelected: Bool) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: AppConstants.UI.checkboxCornerRadius)
                .fill(isSelected ? Color(.blackDay) : Color.clear)
                .frame(width: AppConstants.UI.checkboxSize, height: AppConstants.UI.checkboxSize)
                .overlay(
                    RoundedRectangle(cornerRadius: AppConstants.UI.checkboxCornerRadius)
                        .stroke(Color(.blackDay), lineWidth: AppConstants.UI.checkboxBorderWidth)
                )
            
            if isSelected {
                Image(AppConstants.SystemIcons.checkmark)
                    .font(.system(size: AppConstants.UI.checkmarkFontSize, weight: .bold))
                    .foregroundStyle(Color(.whiteUniversal))
            }
        }
    }
    
    private func radioButtonView(isSelected: Bool) -> some View {
        ZStack {
            Circle()
                .stroke(Color(.blackDay), lineWidth: AppConstants.UI.checkboxBorderWidth)
                .frame(width: AppConstants.UI.checkboxSize, height: AppConstants.UI.checkboxSize)
            
            if isSelected {
                Circle()
                    .fill(Color(.blackDay))
                    .frame(width: AppConstants.UI.radioInnerDotSize, height: AppConstants.UI.radioInnerDotSize)
            }
        }
    }
    
    private var applyButton: some View {
        Button {
            onApply(viewModel.filter)
            router.pop()
        } label: {
            Text(AppConstants.Strings.applyButtonTitle)
                .font(.headline)
                .foregroundStyle(Color.white)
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

#Preview {
    NavigationStack {
        FilterView { _ in }
            .environment(NavigationRouter())
    }
}
