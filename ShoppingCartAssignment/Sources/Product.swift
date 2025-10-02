import Foundation

enum ProductError: Error, LocalizedError {
    case nonPositivePrice(Double)
    var errorDescription: String? {
    switch self {
        case .nonPositivePrice(let price):
        return "Invalid product price: (price). Must be > 0."
    }
    }
}

struct Product: Equatable {
let id: String
var name: String
var price: Double
var category: Category
var description: String?

enum Category: String {
    case electronics, clothing, food, books
}

private static let currencyFormatter: NumberFormatter = {
    let nf = NumberFormatter()
    nf.numberStyle = .currency
    nf.locale = Locale.current
    return nf
}()

var displayPrice: String {
    Product.currencyFormatter.string(from: NSNumber(value: price)) ?? String(format: "$%.2f", price)
}

init(id: String = UUID().uuidString,
     name: String,
     price: Double,
     category: Category,
     description: String? = nil) throws {
    guard price > 0 else { throw ProductError.nonPositivePrice(price) }
    self.id = id
    self.name = name
    self.price = price
    self.category = category
    self.description = description
}

}
