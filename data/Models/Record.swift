import Foundation

struct Record: Codable, Identifiable {
    var id: String
    var date: Date
    var category: Category
    var totalAmount: Double?
    var details: String?
    var largeExpense: Double?
    var foodImages: [String]?
    var drinkImages: [String]?
    var weather: WeatherType?
    var location: String?
    var textContent: String?
    var imageContent: [String]?
    var createdAt: Date
    var updatedAt: Date
}
