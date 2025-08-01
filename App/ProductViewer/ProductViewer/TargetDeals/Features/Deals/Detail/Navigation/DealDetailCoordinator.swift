
import UIKit
import Combine
import SwiftUI

final class DealDetailCoordinator: Coordinator {
    let navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    var cancellables = Set<AnyCancellable>()
    
    private let dealID: Int
    private var viewModel: DealDetailViewModel?
    
    // ✅ Callback for parent coordinator cleanup
    var onFinish: ((DealDetailCoordinator) -> Void)?

    init(navigationController: UINavigationController, dealID: Int) {
        self.navigationController = navigationController
        self.dealID = dealID
    }

    func start() {
        let viewModel = DealDetailViewModel(dealID: dealID, dealService: DealService())
        self.viewModel = viewModel
        
        let detailView = DealDetailView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: detailView)
        
        navigationController.pushViewController(hostingController, animated: true)
        
        bindRoutes(viewModel: viewModel)
    }
    
    private func bindRoutes(viewModel: DealDetailViewModel) {
        viewModel.routePublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] route in
                self?.handleRoute(route)
            }
            .store(in: &cancellables)
    }
    
    private func handleRoute(_ route: DealDetailRoute) {
        switch route {
        case .back:
            goBack()
        case .cart(let dealDetail):
            navigateToCart(with: dealDetail)
        }
    }
    
    private func goBack() {
        navigationController.popViewController(animated: true)
        finish()
        onFinish?(self)
    }
    
    private func navigateToCart(with item: DealDetail) {
        let cartCoordinator = CartCoordinator(
            navigationController: navigationController,
            initialItem: item
        )
        
        addChildCoordinator(cartCoordinator)
        
        // Handle when cart coordinator finishes
        cartCoordinator.onFinish = { [weak self] coordinator in
            self?.removeChildCoordinator(coordinator)
        }
        
        cartCoordinator.start()
    }
}
