import Foundation

func runTests() {
    print("---ShoppingCart Test---")

    // Create products
    let p1 = try! Product(name: "Wireless Headphones", price: 99.99, category: .electronics)
    let p2 = try! Product(name: "T-Shirt", price: 19.99, category: .clothing)
    let p3 = try! Product(name: "Cookbook", price: 29.50, category: .books)

    // Create cart and add items
    let cart = ShoppingCart()
    cart.addItem(product: p1, quantity: 1)
    cart.addItem(product: p2, quantity: 3)
    cart.addItem(product: p3, quantity: 2)
    cart.discountCode = "SAVE10"

    Thread.sleep(forTimeInterval: 0.05) // let async updates complete

    print("Item count:", cart.itemCount)
    print("Subtotal:", cart.subtotal)
    print("Discount:", cart.discountAmount)
    print("Total:", cart.total)

    // Update and remove
    if let id = cart.snapshotItems().first?.product.id {
        cart.updateItemQuantity(productId: id, quantity: 2)
    }
    if let id = cart.snapshotItems().last?.product.id {
        cart.removeItem(productId: id)
    }

    Thread.sleep(forTimeInterval: 0.05)
    print("After updates -> Item count:", cart.itemCount)
    print("New Subtotal:", cart.subtotal)

    // Checkout -> Order
    let address = Address(street: "123 Main St", city: "Almaty", zipCode: "050000", country: "Kazakhstan")
    let order = Order(from: cart, shippingAddress: address)

    print("Order ID:", order.orderId)
    print("Order total:", order.total)
    print("Shipping:\n\(order.shippingAddress.formattedAddress)")

    print("=== End Tests ===")
    ```

}
