import SwiftUI
import SwiftData

/// Vstupní bod aplikace.
/// - `WeatherStore` vytvoříme jednou a pošleme ho do všech obrazovek přes `.environment`.
/// - `.modelContainer(for:)` zapne SwiftData a uloží `FavoriteCity` do souboru na disku.
@main
struct WeatherFavoritesApp: App {
    @State private var store = WeatherStore(service: AppConfig.makeService())

    var body: some Scene {
        WindowGroup {
            FavoritesView()
                .environment(store)
        }
        .modelContainer(for: FavoriteCity.self)
    }
}
