import Foundation
import SwiftData

/// Oblíbené město. Díky `@Model` ho SwiftData umí uložit do databáze na disku.
@Model
final class FavoriteCity {
    var name: String
    var country: String
    var latitude: Double
    var longitude: Double
    var addedAt: Date

    init(name: String, country: String, latitude: Double, longitude: Double, addedAt: Date = Date()) {
        self.name = name
        self.country = country
        self.latitude = latitude
        self.longitude = longitude
        self.addedAt = addedAt
    }

    /// Klíč do slovníku s počasím. Souřadnice jednoznačně určují místo.
    /// (Vypočtená vlastnost se do databáze neukládá.)
    var key: String {
        "\(latitude),\(longitude)"
    }
}
