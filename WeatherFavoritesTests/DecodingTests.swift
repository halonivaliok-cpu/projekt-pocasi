import XCTest
@testable import WeatherFavorites

/// Zkouší, že se JSON z API správně převede na naše struktury (Codable).
final class DecodingTests: XCTestCase {

    func testDecodesCurrentWeather() throws {
        let json = """
        {
          "latitude": 49.22,
          "longitude": 17.67,
          "current": {
            "time": "2026-12-02T10:00",
            "interval": 900,
            "temperature_2m": 3.4,
            "weather_code": 61,
            "wind_speed_10m": 12.1
          }
        }
        """
        let weather = try WeatherService.decodeWeather(from: Data(json.utf8))

        XCTAssertEqual(weather.temperature, 3.4, accuracy: 0.001)
        XCTAssertEqual(weather.weatherCode, 61)
        XCTAssertEqual(weather.windSpeed, 12.1, accuracy: 0.001)
        XCTAssertEqual(weather.condition, .rain)
    }

    func testDecodesCities() throws {
        let json = """
        {
          "results": [
            {
              "id": 3061186,
              "name": "Zlín",
              "latitude": 49.2265,
              "longitude": 17.6706,
              "country": "Česko",
              "admin1": "Zlínský kraj"
            }
          ],
          "generationtime_ms": 1.2
        }
        """
        let cities = try WeatherService.decodeCities(from: Data(json.utf8))

        XCTAssertEqual(cities.count, 1)
        XCTAssertEqual(cities.first?.name, "Zlín")
        XCTAssertEqual(cities.first?.subtitle, "Zlínský kraj, Česko")
    }

    func testNoResultsKeyGivesEmptyArray() throws {
        // Když API nic nenajde, klíč "results" v odpovědi vůbec není.
        let json = #"{"generationtime_ms": 0.5}"#
        let cities = try WeatherService.decodeCities(from: Data(json.utf8))

        XCTAssertTrue(cities.isEmpty)
    }

    func testBrokenJsonThrows() {
        let json = #"{"current": {"temperature_2m": "ahoj"}}"#
        XCTAssertThrowsError(try WeatherService.decodeWeather(from: Data(json.utf8)))
    }
}
