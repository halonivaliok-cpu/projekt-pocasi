import SwiftUI

/// Detail města: velká karta s aktuálním počasím.
struct CityDetailView: View {
    let city: FavoriteCity
    @Environment(WeatherStore.self) private var store

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text(city.country)
                    .foregroundStyle(.secondary)
                content
            }
            .padding()
        }
        .navigationTitle(city.name)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await store.loadWeather(for: city)
        }
    }

    @ViewBuilder
    private var content: some View {
        switch store.weatherStates[city.key] ?? .idle {
        case .idle, .loading:
            ProgressView("Načítám počasí…")
        case .loaded(let weather):
            WeatherCard(weather: weather)
        case .failed(let message):
            VStack(spacing: 12) {
                Text(message)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
                Button("Zkusit znovu") {
                    Task {
                        await store.loadWeather(for: city, force: true)
                    }
                }
            }
        }
    }
}
