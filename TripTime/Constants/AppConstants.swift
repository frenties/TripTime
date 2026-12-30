import SwiftUI

enum AppConstants {
    
    // MARK: - Network
    
    enum Network {
        static let maxStationsResponseSize = 50 * 1024 * 1024
    }
    
    // MARK: - Logging
    
    enum Logging {
        static let defaultSubsystem = "com.triptime.app"
        static let networkTestCategory = "NetworkTest"
    }
    
    // MARK: - UI
    
    enum UI {
        static let defaultStackSpacing: CGFloat = 12
        static let standardPadding: CGFloat = 16
        static let stationVerticalPadding: CGFloat = 14
        static let cardRadius: CGFloat = 20
        static let innerRadius: CGFloat = 20
        static let findButtonRadius: CGFloat = 16
        static let swapButtonSize: CGFloat = 36
        static let findButtonSize = CGSize(width: 150, height: 60)
        static let stationRowHeight: CGFloat = 48
        static let storiesHeight: CGFloat = 140
        static let stationLineLimit = 1
        
        static let searchBarHeight: CGFloat = 36
        static let searchBarRadius: CGFloat = 10
        static let searchBarHorizontalPadding: CGFloat = 8
        static let listRowHeight: CGFloat = 60
        static let chevronFontSize: CGFloat = 14
        static let emptyStateFontSize: CGFloat = 24
        static let swapRotationAngle: Double = 180
        
        static let routeTitleFontSize: CGFloat = 24
        static let tripCardRadius: CGFloat = 24
        static let tripCardSpacing: CGFloat = 8
        static let tripCardPadding: CGFloat = 14
        static let carrierLogoSize: CGFloat = 38
        static let carrierLogoRadius: CGFloat = 12
        static let tripHeaderSpacing: CGFloat = 8
        static let tripTimelineSpacing: CGFloat = 5
        static let transferFontSize: CGFloat = 12
        static let dateFontSize: CGFloat = 12
        static let timeFontSize: CGFloat = 17
        static let durationFontSize: CGFloat = 12
        static let timelineDividerHeight: CGFloat = 1
        static let filterButtonHeight: CGFloat = 60
        static let filterButtonBottomPadding: CGFloat = 24
        static let listBottomInset: CGFloat = 100
        
        static let filterSectionSpacing: CGFloat = 16
        static let filterOptionHeight: CGFloat = 60
        static let checkboxSize: CGFloat = 24
        static let checkboxCornerRadius: CGFloat = 4
        static let checkboxBorderWidth: CGFloat = 2
        static let checkmarkFontSize: CGFloat = 12
        static let radioInnerDotSize: CGFloat = 10
        static let filterOptionFontSize: CGFloat = 17
        
        //MARK: - NavigationRouter
        static let filterButtonIndicatorSpacing: CGFloat = 4
        static let filterIndicatorSize: CGFloat = 8
        
        //MARK: - ErrorView
        static let errorImageSize: CGFloat = 223
        static let errorImageCornerRadius: CGFloat = 70
        static let errorFontSize: CGFloat = 24
        
        static let storiesPlaceholderRadius: CGFloat = 16
        static let storiesPlaceholderOpacity: Double = 0.15
        
    }
    
    enum Strings {
        static let fromPlaceholder = "Откуда"
        static let toPlaceholder = "Куда"
        static let findButtonTitle = "Найти"
        static let citySelectionTitle = "Выбор города"
        static let stationSelectionTitle = "Выбор станции"
        static let searchPlaceholder = "Введите запрос"
        static let cityNotFound = "Город не найден"
        static let stationNotFound = "Станция не найдена"
        static let filterTimeButtonTitle = "Уточнить время"
        static let tripsNotFound = "Вариантов нет"
        static let routeArrow = " → "
        static let departureTimeTitle = "Время отправления"
        static let showTransfersTitle = "Показывать варианты с пересадками"
        static let morningTimeOption = "Утро 06:00 - 12:00"
        static let dayTimeOption = "День 12:00 - 18:00"
        static let eveningTimeOption = "Вечер 18:00 - 00:00"
        static let nightTimeOption = "Ночь 00:00 - 06:00"
        static let yesOption = "Да"
        static let noOption = "Нет"
        static let applyButtonTitle = "Применить"
        static let settingsTitle = "Настройки"
        static let noInternetTitle = "Нет интернета"
        static let serverErrorTitle = "Ошибка сервера"
        
        static let carrierInfoTitle = "Информация о перевозчике"
        static let storiesPlaceholderTitle = "Сторис"
        
    }
    
    // MARK: - SystemIcons
    enum SystemIcons {
        static let chevronLeft = "chevron.left"
        static let chevronRight = "chevron.right"
        static let clearText = "xmark.circle.fill"
        static let checkmark = "checkmark"
    }

}
