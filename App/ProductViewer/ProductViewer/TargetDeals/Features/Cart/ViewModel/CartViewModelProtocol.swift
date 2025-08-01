import Combine
import SwiftUI

protocol CartViewModelProtocol: LoadableViewModel, RoutableViewModel where RouteType == CartRoute {
    var items: [CartItem] { get }
    var totalPrice: String { get }

    func add(item: DealDetail)
    func increaseQuantity(of id: Int?)
    func decreaseQuantity(of id: Int?)
    func goBack()
}
