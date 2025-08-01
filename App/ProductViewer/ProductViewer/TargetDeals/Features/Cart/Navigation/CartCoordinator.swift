import UIKit
import SwiftUI
import Combine

final class CartCoordinator: Coordinator {
    let navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    var cancellables = Set<AnyCancellable>()
    
    private let initialItem: DealDetail?
    private var viewModel: CartViewModel?
    
    var onFinish: ((CartCoordinator) -> Void)?

    init(navigationController: UINavigationController, initialItem: DealDetail? = nil) {
        self.navigationController = navigationController
        self.initialItem = initialItem
    }

    func start() {
        let viewModel = CartViewModel()
        self.viewModel = viewModel
        
        // Add initial item if provided
        if let item = initialItem {
            viewModel.add(item: item)
        }

        let cartView = CartView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: cartView)
        
        navigationController.pushViewController(hostingController, animated: true)
        
        bindRoutes(viewModel: viewModel)
    }

    private func bindRoutes(viewModel: CartViewModel) {
        viewModel.routePublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] route in
                self?.handleRoute(route)
            }
            .store(in: &cancellables)
    }
    
    private func handleRoute(_ route: CartRoute) {
        switch route {
        case .back:
            goBack()
        }
    }
    
    private func goBack() {
        navigationController.popViewController(animated: true)
        finish()
        onFinish?(self)
    }
}
