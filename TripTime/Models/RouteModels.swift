import SwiftUI

struct Station: Identifiable, Hashable {
    let id: String
    let title: String
}

struct City: Identifiable, Hashable {
    let id: String
    let title: String
    let stations: [Station]
}

struct Trip: Identifiable, Hashable {
    let id: String
    let carrierName: String
    let carrierLogo: ImageResource
    let transferInfo: String?
    let departureDate: String
    let departureTime: String
    let arrivalTime: String
    let duration: String
}

enum RouteDirection: Hashable {
    case from
    case to
}

enum DepartureTimeSlot: String, CaseIterable, Identifiable, Hashable {
    case morning
    case day
    case evening
    case night
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .morning:
            return AppConstants.Strings.morningTimeOption
        case .day:
            return AppConstants.Strings.dayTimeOption
        case .evening:
            return AppConstants.Strings.eveningTimeOption
        case .night:
            return AppConstants.Strings.nightTimeOption
        }
    }
    
    func matches(hour: Int) -> Bool {
        switch self {
        case .morning:
            return (6..<12).contains(hour)
        case .day:
            return (12..<18).contains(hour)
        case .evening:
            return (18..<24).contains(hour)
        case .night:
            return (0..<6).contains(hour)
        }
    }
}

struct TripFilter: Equatable, Hashable {
    var selectedTimeSlots: Set<DepartureTimeSlot> = []
    var showTransfers: Bool? = nil
    
    var isEmpty: Bool {
        selectedTimeSlots.isEmpty && showTransfers == nil
    }
}

enum AppErrorType: Hashable {
    case noInternet
    case serverError
    
    var title: String {
        switch self {
        case .noInternet:
            return AppConstants.Strings.noInternetTitle
        case .serverError:
            return AppConstants.Strings.serverErrorTitle
        }
    }
    
    var image: ImageResource {
        switch self {
        case .noInternet:
            return .noInternet
        case .serverError:
            return .serverError
        }
    }
}

// MARK: - MockData

extension City {
    static let mockCities: [City] = [
        City(
            id: "c213",
            title: "Москва",
            stations: [
                Station(id: "s2000001", title: "Киевский вокзал"),
                Station(id: "s2000002", title: "Курский вокзал"),
                Station(id: "s2000003", title: "Ярославский вокзал"),
                Station(id: "s2000004", title: "Белорусский вокзал"),
                Station(id: "s2000005", title: "Савеловский вокзал"),
                Station(id: "s2000006", title: "Ленинградский вокзал")
            ]
        ),
        City(
            id: APITestConfig.spbCityCode,
            title: "Санкт Петербург",
            stations: [
                Station(id: "s9602494", title: "Московский вокзал"),
                Station(id: APITestConfig.ladozhskyStationCode, title: "Ладожский вокзал"),
                Station(id: "s9602497", title: "Балтийский вокзал"),
                Station(id: "s9602496", title: "Витебский вокзал"),
                Station(id: "s9602495", title: "Финляндский вокзал")
            ]
        ),
        City(
            id: APITestConfig.petrozavodskCityCode,
            title: "Петрозаводск",
            stations: [
                Station(id: "s9603093", title: "Петрозаводск-Пасс.")
            ]
        ),
        City(
            id: "c239",
            title: "Сочи",
            stations: [
                Station(id: "s9612913", title: "Вокзал Сочи"),
                Station(id: "s9613022", title: "Вокзал Адлер")
            ]
        ),
        City(
            id: "c11450",
            title: "Горный воздух",
            stations: [
                Station(id: "s9613111", title: "Станция Горный воздух")
            ]
        ),
        City(
            id: "c35",
            title: "Краснодар",
            stations: [
                Station(id: "s9612910", title: "Краснодар-1"),
                Station(id: "s9612911", title: "Краснодар-2")
            ]
        ),
        City(
            id: "c43",
            title: "Казань",
            stations: [
                Station(id: "s9607404", title: "Казань-Пасс."),
                Station(id: "s9607405", title: "Восстание-Пасс.")
            ]
        ),
        City(
            id: "c66",
            title: "Омск",
            stations: [
                Station(id: "s9608401", title: "Омск-Пасс.")
            ]
        )
    ]
}

extension Trip {
    static let mockTrips: [Trip] = [
        Trip(
            id: "1",
            carrierName: "РЖД",
            carrierLogo: .rzdLogo,
            transferInfo: "С пересадкой в Костроме",
            departureDate: "14 января",
            departureTime: "22:30",
            arrivalTime: "08:15",
            duration: "20 часов"
        ),
        Trip(
            id: "2",
            carrierName: "ФГК",
            carrierLogo: .fgkLogo,
            transferInfo: nil,
            departureDate: "15 января",
            departureTime: "01:15",
            arrivalTime: "09:00",
            duration: "9 часов"
        ),
        Trip(
            id: "3",
            carrierName: "Урал логистика",
            carrierLogo: .uralLogisticLogo,
            transferInfo: nil,
            departureDate: "16 января",
            departureTime: "12:30",
            arrivalTime: "21:00",
            duration: "9 часов"
        ),
        Trip(
            id: "4",
            carrierName: "РЖД",
            carrierLogo: .rzdLogo,
            transferInfo: "С пересадкой в Костроме",
            departureDate: "17 января",
            departureTime: "22:30",
            arrivalTime: "08:15",
            duration: "20 часов"
        ),
        Trip(
            id: "5",
            carrierName: "РЖД",
            carrierLogo: .rzdLogo,
            transferInfo: nil,
            departureDate: "17 января",
            departureTime: "22:30",
            arrivalTime: "08:15",
            duration: "20 часов"
        )
    ]
}
