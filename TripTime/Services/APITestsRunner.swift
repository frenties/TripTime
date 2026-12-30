import Foundation
import OSLog
import OpenAPIRuntime
import OpenAPIURLSession

enum APITestRunner {

    // MARK: - Constants

    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? AppConstants.Logging.defaultSubsystem,
        category: AppConstants.Logging.networkTestCategory
    )

    // MARK: - Public Methods

    static func testAllServices() async {
        guard let serverURL = try? Servers.Server1.url() else {
            logger.fault("Invalid server URL")
            return
        }

        let client = Client(
            serverURL: serverURL,
            transport: URLSessionTransport(),
            middlewares: [AuthenticationMiddleware(apiKey: APITestConfig.apiKey)]
        )

        var lastThreadUid: String?

        await executeRequest("1. NearestStations") {
            let service = NearestStationsService(client: client)
            let result = try await service.getNearestStations(
                lat: APITestConfig.spbLat,
                lng: APITestConfig.spbLng,
                distance: APITestConfig.searchDistance
            )
            let stationName = result.stations?.first?.title ?? "nil"
            logger.info("1. NearestStations: \(stationName, privacy: .public)")
        }

        await executeRequest("2. SearchSegments") {
            let service = SearchSegmentsService(client: client)
            let result = try await service.getSchedualBetweenStations(
                from: APITestConfig.spbCityCode,
                to: APITestConfig.petrozavodskCityCode
            )
            let routeTitle = result.segments?.first?.thread?.title ?? "nil"
            logger.info("2. SearchSegments: \(routeTitle, privacy: .public)")
        }

        await executeRequest("3. StationSchedule") {
            let service = StationScheduleService(client: client)
            let result = try await service.getStationSchedule(
                station: APITestConfig.ladozhskyStationCode
            )
            lastThreadUid = result.schedule?.compactMap { $0.thread?.uid }.first
            let stationTitle = result.station?.title ?? "nil"
            let firstTrip = result.schedule?.first?.thread?.title ?? "nil"
            logger.info("3. StationSchedule: \(stationTitle, privacy: .public) — \(firstTrip, privacy: .public)")
        }

        await executeRequest("4. RouteStations") {
            guard let uid = lastThreadUid else {
                logger.warning("4. RouteStations: missing thread uid")
                return
            }
            let service = RouteStationsService(client: client)
            let result = try await service.getRouteStations(
                uid: uid,
                from: APITestConfig.ladozhskyStationCode,
                to: APITestConfig.petrozavodskCityCode
            )
            let firstStop = result.stops?.first?.station?.title ?? "nil"
            let lastStop = result.stops?.last?.station?.title ?? "nil"
            logger.info("4. RouteStations: \(firstStop, privacy: .public) -> \(lastStop, privacy: .public)")
        }

        await executeRequest("5. NearestCity") {
            let service = NearestCityService(client: client)
            let result = try await service.getNearestCity(
                lat: APITestConfig.sortavalaLat,
                lng: APITestConfig.sortavalaLng
            )
            logger.info("5. NearestCity: \(result.title ?? "nil", privacy: .public)")
        }

        await executeRequest("6. CarrierInfo") {
            let service = CarrierInfoService(client: client)
            let result = try await service.getCarrierInfo(
                code: APITestConfig.rzdCarrierCode
            )
            let title = result.carrier?.title ?? result.carriers?.first?.title ?? "nil"
            logger.info("6. CarrierInfo: \(title, privacy: .public)")
        }

        await executeRequest("7. AllStations") {
            let service = AllStationsService(client: client)
            let result = try await service.getAllStations()
            let countryTitle = result.countries?.first?.title ?? "nil"
            logger.info("7. AllStations: \(countryTitle, privacy: .public)")
        }

        await executeRequest("8. Copyright") {
            let service = CopyrightService(client: client)
            let result = try await service.getCopyright()
            let text = result.copyright?.text ?? "nil"
            logger.info("8. Copyright: \(text, privacy: .public)")
        }
    }

    // MARK: - Private Methods

    private static func executeRequest(_ name: String, operation: () async throws -> Void) async {
        do {
            try await operation()
        } catch let clientError as ClientError {
            logger.error(
                "[\(name, privacy: .public)] \(clientError.operationID, privacy: .public): \(clientError.causeDescription, privacy: .public) | \(String(describing: clientError.underlyingError), privacy: .public)"
            )
        } catch {
            logger.error(
                "[\(name, privacy: .public)] \(String(describing: error), privacy: .public)"
            )
        }
    }
}
