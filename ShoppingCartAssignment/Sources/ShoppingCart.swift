import Foundation

final class ShoppingCart {
    private(set) var items: [CartItem]
    var discountCode: String?
    private let syncQueue = DispatchQueue(label: "shoppingcart.sync.queue", attributes: .concurrent)

    init(items: [CartItem] = []) {
        self.items = items
    }

    func addItem(product: Product, quantity: Int = 1) {
        guard quantity > 0 else { return }
        syncQueue.async(flags: .barrier) {
            if let index = self.items.firstIndex(where: { $0.product.id == product.id }) {
                var existing = self.items[index]
                try? existing.increaseQuantity(by: quantity)
                self.items[index] = existing
            } else {
                self.items.append(CartItem(product: product, quantity: quantity))
            }
        }
    }

    func removeItem(productId: String) {
        syncQueue.async(flags: .barrier) {
            if let idx = self.items.firstIndex(where: { $0.product.id == productId }) {
                self.items.remove(at: idx)
            }
        }
    }

    func updateItemQuantity(productId: String, quantity: Int) {
        guard quantity >= 0 else { return }
        syncQueue.async(flags: .barrier) {
            if let idx = self.items.firstIndex(where: { $0.product.id == productId }) {
                if quantity == 0 {
                    self.items.remove(at: idx)
                } else {
                    var item = self.items[idx]
                    try? item.updateQuantity(quantity)
                    self.items[idx] = item
                }
            }
        }
    }

    func clearCart() {
        syncQueue.async(flags: .barrier) { self.items.removeAll() }
    }

    var subtotal: Double {
        var sum: Double = 0
        syncQueue.sync { sum = items.reduce(0) { $0 + $1.subtotal } }
        return sum
    }

    var discountAmount: Double {
        guard let code = discountCode?.uppercased() else { return 0 }
        let rate: Double
        switch code {
        case "SAVE10": rate = 0.10
        case "SAVE20": rate = 0.20
        default: rate = 0
        }
        return subtotal * rate
    }

    var total: Double {
        subtotal - discountAmount
    }

    var itemCount: Int {
        var sum = 0
        syncQueue.sync { sum = items.reduce(0) { $0 + $1.quantity } }
        return sum
    }

    var isEmpty: Bool {
        var empty = true
        syncQueue.sync { empty = items.isEmpty }
        return empty
    }

    func snapshotItems() -> [CartItem] {
        var copy: [CartItem] = []
        syncQueue.sync { copy = items }
        return copy
    }

}
