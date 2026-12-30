import Foundation

enum APITestConfig {
    static let apiKey = "f76a4d7e-72cc-4d31-8b7d-81241d57bf70"
    
    // 1. Ближайшие станции (Ладожский вокзал, Санкт-Петербург)
    static let spbLat = 59.9327
    static let spbLng = 30.4396
    static let searchDistance = 1
    
    // 2. Рейсы между городами (Санкт-Петербург c2 -> Петрозаводск c18)
    static let spbCityCode = "c2"
    static let petrozavodskCityCode = "c18"
    
    // 3. Расписание по станции (Ладожский вокзал СПб: s9602499)
    static let ladozhskyStationCode = "s9602499"
    
    // 5. Ближайший город (Сортавала, Республика Карелия)
    static let sortavalaLat = 61.7027
    static let sortavalaLng = 30.6912
    
    // 6. Перевозчик (112 — РЖД / ФПК)
    static let rzdCarrierCode = "112"
}
