import SwiftUI
import SwiftData

/// Hlavní obrazovka: seznam oblíbených měst.
struct FavoritesView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(WeatherStore.self) private var store

    // @Query načte města z databáze a sám se aktualizuje, když se data změní.
    @Query(sort: \FavoriteCity.addedAt) private var cities: [FavoriteCity]

    @State private var showingSearch = false

    var body: some View {
        NavigationStack {
            Group {
                if cities.isEmpty {
                    ContentUnavailableView(
                        "Žádná oblíbená města",
                        systemImage: "cloud.sun",
                        description: Text("Klepni na + a přidej první město.")
                    )
                } else {
                    List {
                        ForEach(cities) { city in
                            NavigationLink(value: city) {
                                CityRow(city: city)
                            }
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    delete(city)
                                } label: {
                                    Label("Smazat", systemImage: "trash")
                                }
                            }
                        }
                    }
                    .refreshable {
                        await store.refreshAll(cities)
                    }
                }
            }
            .navigationTitle("Počasí")
            // Odkaz NavigationLink(value:) potřebuje k otevření detailu tohle:
            .navigationDestination(for: FavoriteCity.self) { city in
                CityDetailView(city: city)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingSearch = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Přidat město")
                    .accessibilityIdentifier("addCityButton")
                }
            }
            .sheet(isPresented: $showingSearch) {
                CitySearchView()
            }
            .task {
                resetDataIfNeeded()
            }
        }
    }

    private func delete(_ city: FavoriteCity) {
        modelContext.delete(city)
        // Uložíme hned, aby smazání přežilo i okamžité ukončení aplikace.
        try? modelContext.save()
    }

    /// Jen pro UI testy (argument -resetData): začni s prázdným seznamem.
    private func resetDataIfNeeded() {
        guard AppConfig.shouldResetData else { return }
        try? modelContext.delete(model: FavoriteCity.self)
        try? modelContext.save()
    }
}

#Preview {
    FavoritesView()
        .environment(WeatherStore(service: MockWeatherService()))
        .modelContainer(for: FavoriteCity.self, inMemory: true)
}
