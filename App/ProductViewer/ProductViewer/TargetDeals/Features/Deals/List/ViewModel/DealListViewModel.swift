import Foundation
import Combine

final class DealListViewModel: DealListViewModelProtocol {

    @Published var state: LoadableState<[Deal]> = .idle
    var statePublisher: AnyPublisher<LoadableState<[Deal]>, Never> {
        $state.eraseToAnyPublisher()
    }

    private let routeSubject = PassthroughSubject<DealListRoute, Never>()
    var routePublisher: AnyPublisher<DealListRoute, Never> {
        routeSubject.eraseToAnyPublisher()
    }

    private let dealService: DealServiceProtocol
    private var allDeals: [Deal] = []

    var deals: [DealCellPresentable] {
        allDeals.map { DealTableViewCellViewModel(deal: $0) }
    }

    init(dealService: DealServiceProtocol) {
        self.dealService = dealService
    }

    func loadData() {
        Task { @MainActor in
            state = .loading
            do {
                let fetchedDeals = try await dealService.fetchDeals()
                self.allDeals = fetchedDeals.products ?? []
                state = self.allDeals.isEmpty ? .empty : .loaded(self.allDeals)
            } catch {
                state = .failed(error)
            }
        }
    }

    func selectDeal(_ deal: Deal) {
        routeSubject.send(.showDealDetail(id: deal.id ?? 0))
    }

    func deal(for id: Int) -> Deal? {
        allDeals.first { $0.id == id }
    }
}
