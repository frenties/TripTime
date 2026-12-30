import SwiftUI

struct ErrorView: View {
    
    // MARK: - Properties
    
    let errorType: AppErrorType
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: AppConstants.UI.standardPadding) {
            Spacer()
            
            Image(errorType.image)
                .resizable()
                .scaledToFill()
                .frame(
                    width: AppConstants.UI.errorImageSize,
                    height: AppConstants.UI.errorImageSize
                )
                .clipShape(RoundedRectangle(cornerRadius: AppConstants.UI.errorImageCornerRadius))
            
            Text(errorType.title)
                .font(.system(size: AppConstants.UI.errorFontSize, weight: .bold))
                .foregroundStyle(Color(.blackDay))
                .multilineTextAlignment(.center)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, AppConstants.UI.standardPadding)
    }
}

// MARK: - Preview

#Preview("Нет интернета") {
    TabView {
        ErrorView(errorType: .noInternet)
            .tabItem {
                Image(.scheduleIcon)
            }
        Color.clear
            .tabItem {
                Image(.settingsIcon)
            }
    }
    .tint(Color(.blackDay))
}

#Preview("Ошибка сервера") {
    TabView {
        ErrorView(errorType: .serverError)
            .tabItem {
                Image(.scheduleIcon)
            }
    }
    .tint(Color(.blackDay))
}
