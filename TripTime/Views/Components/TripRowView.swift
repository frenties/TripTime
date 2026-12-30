import SwiftUI

struct TripRowView: View {
    
    // MARK: - Properties
    
    let trip: Trip
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: AppConstants.UI.tripCardPadding) {
            headerSection
            timelineSection
        }
        .padding(AppConstants.UI.tripCardPadding)
        .background(Color(.lightGrayYP))
        .clipShape(RoundedRectangle(cornerRadius: AppConstants.UI.tripCardRadius))
    }
    
    // MARK: - Subviews
    
    private var headerSection: some View {
        HStack(alignment: .top, spacing: AppConstants.UI.tripHeaderSpacing) {
            Image(trip.carrierLogo)
                .resizable()
                .scaledToFit()
                .frame(
                    width: AppConstants.UI.carrierLogoSize,
                    height: AppConstants.UI.carrierLogoSize
                )
                .clipShape(RoundedRectangle(cornerRadius: AppConstants.UI.carrierLogoRadius))
            
            VStack(alignment: .leading, spacing: .zero) {
                Text(trip.carrierName)
                    .font(.system(size: AppConstants.UI.timeFontSize, weight: .regular))
                    .foregroundStyle(Color(.blackUniversal))
                
                if let transferInfo = trip.transferInfo {
                    Text(transferInfo)
                        .font(.system(size: AppConstants.UI.transferFontSize, weight: .regular))
                        .foregroundStyle(Color(.redUniversal))
                }
            }
            
            Spacer()
            
            Text(trip.departureDate)
                .font(.system(size: AppConstants.UI.dateFontSize, weight: .regular))
                .foregroundStyle(Color(.blackUniversal))
        }
    }
    
    private var timelineSection: some View {
        HStack(spacing: AppConstants.UI.tripTimelineSpacing) {
            Text(trip.departureTime)
                .font(.system(size: AppConstants.UI.timeFontSize, weight: .regular))
                .foregroundStyle(Color(.blackUniversal))
            
            Rectangle()
                .fill(Color(.grayUniversal))
                .frame(height: AppConstants.UI.timelineDividerHeight)
            
            Text(trip.duration)
                .font(.system(size: AppConstants.UI.durationFontSize, weight: .regular))
                .foregroundStyle(Color(.blackUniversal))
            
            Rectangle()
                .fill(Color(.grayUniversal))
                .frame(height: AppConstants.UI.timelineDividerHeight)
            
            Text(trip.arrivalTime)
                .font(.system(size: AppConstants.UI.timeFontSize, weight: .regular))
                .foregroundStyle(Color(.blackUniversal))
        }
    }
}

// MARK: - Preview

#Preview {
    TripRowView(
        trip: Trip(
            id: "1",
            carrierName: "РЖД",
            carrierLogo: .rzdLogo,
            transferInfo: "С пересадкой в Костроме",
            departureDate: "14 января",
            departureTime: "22:30",
            arrivalTime: "08:15",
            duration: "20 часов"
        )
    )
    .padding()
}
