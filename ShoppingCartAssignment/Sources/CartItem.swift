import Foundation

enum CartItemError: Error, LocalizedError {
    case invalidQuantity(Int)
    var errorDescription: String? {
        switch self {
            case .invalidQuantity(let q):
            return "Invalid quantity: (q). Must be >= 0."
        }
    }
}

struct CartItem: Equatable {
    let product: Product
    private(set) var quantity: Int

    var subtotal: Double {
        product.price * Double(quantity)
    }

    mutating func updateQuantity(_ newQuantity: Int) throws {
        guard newQuantity >= 0 else { throw CartItemError.invalidQuantity(newQuantity) }
        self.quantity = newQuantity
    }

    mutating func increaseQuantity(by amount: Int) throws {
        guard amount > 0 else { throw CartItemError.invalidQuantity(amount) }
        self.quantity += amount
    }

}
