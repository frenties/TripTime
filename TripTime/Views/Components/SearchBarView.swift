import SwiftUI

struct SearchBarView: View {
    
    // MARK: - Properties
    
    @Binding var text: String
    
    // MARK: - Body
    
    var body: some View {
        HStack(spacing: AppConstants.UI.searchBarHorizontalPadding) {
            Image(.searchIcon)
                .renderingMode(.template)
                .foregroundStyle(text.isEmpty ? Color(.grayUniversal) : Color(.blackDay))
            
            
            TextField(AppConstants.Strings.searchPlaceholder,
                      text: $text)
            .foregroundStyle(Color(.blackDay))
            .autocorrectionDisabled()
            
            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(AppConstants.SystemIcons.clearText)
                        .foregroundStyle(Color(.grayUniversal))
                }
            }
        }
        .padding(.horizontal, AppConstants.UI.searchBarHorizontalPadding)
        .frame(height: AppConstants.UI.searchBarHeight)
        .background(Color(.lightGrayYP))
        .clipShape(RoundedRectangle(cornerRadius: AppConstants.UI.searchBarRadius))
    }
}

// MARK: - Preview

#Preview {
    SearchBarView(text: .constant(""))
        .padding()
}
