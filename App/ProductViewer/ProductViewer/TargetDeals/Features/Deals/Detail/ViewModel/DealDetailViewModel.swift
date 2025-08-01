import Foundation
import Combine

final class DealDetailViewModel: DealDetailViewModelProtocol, ObservableObject {

    @Published var state: LoadableState<DealDetail> = .idle
    var statePublisher: AnyPublisher<LoadableState<DealDetail>, Never> {
        $state.eraseToAnyPublisher()
    }

    private let dealID: Int
    private let dealService: DealServiceProtocol
    private let routeSubject = PassthroughSubject<DealDetailRoute, Never>()
    private var hasLoadedOnce = false

    var routePublisher: AnyPublisher<DealDetailRoute, Never> {
        routeSubject.eraseToAnyPublisher()
    }

    init(
        dealID: Int,
        dealService: DealServiceProtocol
    ) {
        self.dealID = dealID
        self.dealService = dealService
    }

    func loadData() {
        guard !hasLoadedOnce else { return }
            hasLoadedOnce = true
        Task { @MainActor in
            state = .loading
            do {
                let deal = try await dealService.fetchDealDetail(for: dealID)
                state = .loaded(deal)
            } catch {
                state = .failed(error)
            }
        }
    }

    func addToCart(deal: DealDetail) {
        routeSubject.send(.cart(deal))
    }

    func backToList() {
        routeSubject.send(.back)
    }
}
