//
//  DealListCoordinator 2.swift
//  ProductViewer
//
//  Created by Aditya on 01/08/25.
//  Copyright © 2025 Target. All rights reserved.
//


import UIKit
import Combine
import SwiftUI

final class DealListCoordinator {
    private let navigationController: UINavigationController
    private var cancellables = Set<AnyCancellable>()

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let viewModel = DealListViewModel(dealService: DealService())
        let controller = DealListViewController(viewModel: viewModel)
        navigationController.setViewControllers([controller], animated: false)

        viewModel.routePublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] route in
                switch route {
                case .showDealDetail(let id):
                    self?.navigateToDetail(id: id)
                }
            }
            .store(in: &cancellables)
    }

    private func navigateToDetail(id: Int) {
        let detailViewModel = DealDetailViewModel(id: id, dealService: DealService())
        let detailView = DealDetailView(viewModel: detailViewModel)
        let hosting = UIHostingController(rootView: detailView)
        navigationController.pushViewController(hosting, animated: true)
    }
}
