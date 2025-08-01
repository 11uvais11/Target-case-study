import UIKit
import Combine
import SwiftUI

final class DealListCoordinator: Coordinator {
    let navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    var cancellables = Set<AnyCancellable>()
    
    private var dealListViewModel: DealListViewModel?

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let viewModel = DealListViewModel(dealService: DealService())
        self.dealListViewModel = viewModel
        
        let controller = DealListViewController(viewModel: viewModel)
        navigationController.setViewControllers([controller], animated: false)

        bindRoutes(viewModel: viewModel)
    }
    
    private func bindRoutes(viewModel: DealListViewModel) {
        viewModel.routePublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] route in
                self?.handleRoute(route)
            }
            .store(in: &cancellables)
    }
    
    private func handleRoute(_ route: DealListRoute) {
        switch route {
        case .showDealDetail(let id):
            navigateToDetail(id: id)
        }
    }

    private func navigateToDetail(id: Int) {
        let detailCoordinator = DealDetailCoordinator(
            navigationController: navigationController,
            dealID: id
        )
        
        addChildCoordinator(detailCoordinator)
        
        // Handle when detail coordinator finishes
        detailCoordinator.onFinish = { [weak self] coordinator in
            self?.removeChildCoordinator(coordinator)
        }
        
        detailCoordinator.start()
    }
}
