import Foundation

/// Nastavení aplikace podle argumentů, se kterými byla spuštěna.
/// Používají je jen automatické UI testy; při běžném spuštění se nic z toho nestane.
enum AppConfig {
    private static var arguments: [String] { ProcessInfo.processInfo.arguments }

    /// UI test: místo skutečného internetu použij falešnou službu (test je rychlý a nezávislý na síti).
    static var isUITesting: Bool { arguments.contains("-uitesting") }

    /// UI test: simuluj, že není internet.
    static var simulateOffline: Bool { arguments.contains("-simulateOffline") }

    /// UI test: při startu smaž všechna uložená oblíbená města (čistý začátek testu).
    static var shouldResetData: Bool { arguments.contains("-resetData") }

    static func makeService() -> WeatherServicing {
        if isUITesting {
            return MockWeatherService(shouldFail: simulateOffline)
        }
        return WeatherService()
    }
}
