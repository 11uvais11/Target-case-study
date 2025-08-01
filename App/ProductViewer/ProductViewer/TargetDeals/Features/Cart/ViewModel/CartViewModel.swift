import Foundation
import Combine

final class CartViewModel: CartViewModelProtocol {

    @Published var state: LoadableState<[CartItem]> = .idle
    var statePublisher: AnyPublisher<LoadableState<[CartItem]>, Never> {
        $state.eraseToAnyPublisher()
    }

    private let routeSubject = PassthroughSubject<CartRoute, Never>()
    var routePublisher: AnyPublisher<CartRoute, Never> {
        routeSubject.eraseToAnyPublisher()
    }

    @Published private(set) var items: [CartItem] = [] {
        didSet {
            // Update state only if item added or removed
            if items.isEmpty {
                state = .empty
            } else if case .loaded = state {
                // Don't reset state to avoid animation flickers
            } else {
                state = .loaded(items)
            }
        }
    }

    var totalPrice: String {
        let total = items.reduce(0) { result, item in
            let price = item.unitPrice ?? 0
            let qty = item.quantity ?? 1
            return result + (price * qty)
        }
        return String(format: "$%.2f", Double(total) / 100.0)
    }

    func add(item: DealDetail) {
        guard let id = item.id else { return }

        if let index = items.firstIndex(where: { $0.id == id }) {
            let currentQty = items[index].quantity ?? 0
            items[index].quantity = currentQty + 1
        } else {
            let newItem = CartItem(
                id: item.id ?? 0,
                title: item.title,
                imageUrl: item.imageUrl,
                quantity: 1,
                unitPrice: item.salePrice?.amountInCents ?? item.regularPrice?.amountInCents
            )
            items.append(newItem)
        }
    }

    func increaseQuantity(of id: Int?) {
        guard let id else { return }
        if let index = items.firstIndex(where: { $0.id == id }) {
            let currentQty = items[index].quantity ?? 0
            items[index].quantity = currentQty + 1
            state = .loaded(items)
        }
    }

    func decreaseQuantity(of id: Int?) {
        guard let id else { return }
        if let index = items.firstIndex(where: { $0.id == id }) {
            let currentQty = items[index].quantity ?? 1
            if currentQty > 1 {
                items[index].quantity = currentQty - 1
                state = .loaded(items)
            } else {
                items.remove(at: index)
                state = .loaded(items)
            }
        }
    }

    func goBack() {
        routeSubject.send(.back)
    }
}
