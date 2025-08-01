import Foundation
import Combine

protocol DealDetailViewModelProtocol: LoadableViewModel, RoutableViewModel where RouteType == DealDetailRoute {
    func loadData()
    func addToCart(deal: DealDetail)
    func backToList()
}

