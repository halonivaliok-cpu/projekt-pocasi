import Foundation

// Struktury, do kterých `JSONDecoder` převede odpověď z API (proto `Codable`).
// Názvy vlastností musí odpovídat klíčům v JSONu, jinak se použije `CodingKeys`.

/// Odpověď vyhledávání měst: {"results": [ ... ]}.
/// Když API nic nenajde, klíč "results" v JSONu vůbec není, proto je pole volitelné (`?`).
struct GeocodingResponse: Codable {
    let results: [GeocodingResult]?
}

/// Jedno nalezené město.
struct GeocodingResult: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let country: String?
    let admin1: String?
    let latitude: Double
    let longitude: Double

    /// Podtitulek do seznamu, např. "Zlínský kraj, Česko".
    var subtitle: String {
        [admin1, country]
            .compactMap { $0 }
            .joined(separator: ", ")
    }
}

/// Odpověď s počasím: {"current": { ... }}.
struct WeatherResponse: Codable {
    let current: CurrentWeather
}

/// Aktuální počasí. V JSONu se klíče jmenují jinak (`temperature_2m`), proto `CodingKeys`.
struct CurrentWeather: Codable, Equatable {
    let temperature: Double
    let weatherCode: Int
    let windSpeed: Double

    enum CodingKeys: String, CodingKey {
        case temperature = "temperature_2m"
        case weatherCode = "weather_code"
        case windSpeed = "wind_speed_10m"
    }
}
