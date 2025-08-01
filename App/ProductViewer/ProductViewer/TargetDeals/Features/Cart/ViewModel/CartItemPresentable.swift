protocol CartItemPresentable {
    var id: Int { get }
    var title: String? { get }
    var imageUrl: String? { get }
    var quantity: Int? { get set }
    var unitPrice: Int? { get }
    var totalPrice: String { get }
}

