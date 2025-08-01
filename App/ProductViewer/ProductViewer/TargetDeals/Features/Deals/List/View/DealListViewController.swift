import UIKit
import Combine
import SwiftUI

final class DealListViewController: UIViewController {

    private let viewModel: any DealListViewModelProtocol
    private var cancellables = Set<AnyCancellable>()
    private let tableView = UITableView()
    private let navBarHost: UnifiedNavBarHostingController

    init(viewModel: any DealListViewModelProtocol) {
        self.viewModel = viewModel
        self.navBarHost = UnifiedNavBarHostingController(config: NavBarConfig(
            title: "Deals",
            showBackButton: false,
            onBack: nil
        ))
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupNavBar()
        setupTableView()
        bindViewModel()
        viewModel.loadData()
    }

    private func setupNavBar() {
        addChild(navBarHost)
        view.addSubview(navBarHost.view)
        navBarHost.didMove(toParent: self)

        navBarHost.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            navBarHost.view.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            navBarHost.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            navBarHost.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            navBarHost.view.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    private func setupTableView() {
        view.addSubview(tableView)

        view.pinSubview(tableView, edges: [.left, .right, .bottom])
        tableView.topAnchor.constraint(equalTo: navBarHost.view.bottomAnchor).isActive = true

        tableView.register(DealTableViewCell.self, forCellReuseIdentifier: "DealCell")
        tableView.dataSource = self
        tableView.delegate = self
    }

    private func bindViewModel() {
        viewModel.statePublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                self?.updateStateOverlay(for: state)
                if case .loaded = state {
                    self?.tableView.reloadData()
                }
            }
            .store(in: &cancellables)
    }
}

extension DealListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.deals.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellViewModel = viewModel.deals[indexPath.row]
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "DealCell", for: indexPath) as? DealTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: cellViewModel)
        return cell
    }
}

extension DealListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cellViewModel = viewModel.deals[indexPath.row]
        if let deal = viewModel.deal(for: cellViewModel.id) {
            viewModel.selectDeal(deal)
        }
    }
}
