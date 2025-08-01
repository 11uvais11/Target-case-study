import Foundation

struct CartItem: Identifiable, CartItemPresentable {
    var id: Int
    var title: String?
    var imageUrl: String?
    var quantity: Int?
    var unitPrice: Int?

    var totalPrice: String {
        let qty = quantity ?? 1
        let price = unitPrice ?? 0
        let total = Double(qty * price) / 100.0
        return String(format: "$%.2f", total)
    }
}

