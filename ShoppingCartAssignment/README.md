# Shopping Cart Assignment – README

## Project Overview

This project implements a simple **Shopping Cart System** in Swift that demonstrates the difference between **value types (structs)** and **reference types (classes)**. It contains models for `Product`, `CartItem`, `ShoppingCart`, `Order`, and `Address`. The system allows you to add/remove products, manage cart state, apply discounts, and generate immutable order snapshots at checkout.

---

## Design Choices

### Why `class` for `ShoppingCart`?

The **ShoppingCart** represents a shared, mutable entity that should maintain a consistent state across the application. Multiple parts of the app (UI screens, checkout flow, API sync) need to reference the *same* cart instance. This requires **reference semantics**—if the user adds an item on one screen, the change is visible on another without copying data. A class ensures the cart has a unique **identity** and shared state.

### Why `struct` for `Product` and `Order`?

* **Product**: Products are plain data values with no identity requirement. Copying a `Product` creates an independent instance, which is correct because a product like "T-shirt" is the same regardless of which variable holds it.
* **Order**: An order is an immutable snapshot of the cart at checkout. Once created, it should never change. Using a struct enforces **value semantics** and immutability by design, ensuring the integrity of historical orders.

---

## Semantics Examples

### Reference Semantics Example

In the `ShoppingCart` class:

```swift
let cartA = ShoppingCart()
let cartB = cartA
cartA.addItem(product: p1, quantity: 2)
print(cartB.itemCount) // Reflects the change because both refer to the same instance
```

Here, **reference semantics** matter because `cartA` and `cartB` point to the same object. Changes in one are immediately visible in the other.

### Value Semantics Example

In the `CartItem` struct:

```swift
var item1 = CartItem(product: p1, quantity: 1)
var item2 = item1
item2.updateQuantity(5)
print(item1.quantity) // Still 1, unchanged
```

This demonstrates **value semantics**: copying a `CartItem` produces a separate instance, and modifications don’t affect the original.

---

## Challenges and Solutions

1. **Price Validation in Product**
   Challenge: Preventing products with invalid (non-positive) prices.
   Solution: Implemented a **throwing initializer** in `Product` that validates input and throws an error if price ≤ 0.

2. **Cart Item Quantity Management**
   Challenge: Updating quantities safely, including disallowing negatives.
   Solution: Added `mutating` methods in `CartItem` with validation, and treated quantity `0` as removal from the cart.

3. **Ensuring ShoppingCart Consistency**
   Challenge: Managing shared cart state safely in a multi-threaded environment.
   Solution: Used a **concurrent dispatch queue with barrier writes** to avoid race conditions.

4. **Currency Formatting**
   Challenge: Displaying user-friendly prices.
   Solution: Implemented a static `NumberFormatter` in `Product` for consistent currency formatting across the app.

---

## Conclusion

This assignment demonstrates practical use of **structs vs classes** in Swift:

* Use **structs** for lightweight, copyable data with value semantics (`Product`, `CartItem`, `Order`, `Address`).
* Use **classes** for stateful, identity-based objects shared across the app (`ShoppingCart`).

The system is modular, testable, and adheres to best practices in Swift development.

---
