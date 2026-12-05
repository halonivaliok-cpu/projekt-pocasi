import Foundation

/// Falešná služba bez internetu. Používá se v testech a v náhledech (#Preview).
struct MockWeatherService: WeatherServicing {
    var shouldFail = false

    func searchCities(name: String) async throws -> [GeocodingResult] {
        if shouldFail { throw URLError(.notConnectedToInternet) }
        return [
            GeocodingResult(
                id: 1,
                name: "Zlín",
                country: "Česko",
                admin1: "Zlínský kraj",
                latitude: 49.2265,
                longitude: 17.6706
            )
        ]
    }

    func currentWeather(latitude: Double, longitude: Double) async throws -> CurrentWeather {
        if shouldFail { throw URLError(.notConnectedToInternet) }
        return CurrentWeather(temperature: 12.5, weatherCode: 3, windSpeed: 10)
    }
}
