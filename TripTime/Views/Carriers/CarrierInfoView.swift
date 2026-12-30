import SwiftUI

struct CarrierInfoView: View {

    // MARK: - Properties

    let carrierName: String
    @Environment(NavigationRouter.self) private var router

    // MARK: - Body

    var body: some View {
        VStack {
            Spacer()
            Text(carrierName)
                .font(.system(size: AppConstants.UI.routeTitleFontSize, weight: .bold))
                .foregroundStyle(Color(.blackDay))
            Spacer()
        }
        .navigationTitle(AppConstants.Strings.carrierInfoTitle)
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
}

// MARK: - Preview

#Preview {
    NavigationStack {
        CarrierInfoView(carrierName: "ОАО «РЖД»")
            .environment(NavigationRouter())
    }
}
