import XCTest
import Combine
@testable import ProductViewer

final class DealListViewModelTests: XCTestCase {

    private var viewModel: DealListViewModel?
    private var mockService: MockDealService?
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()
        let service = MockDealService()
        mockService = service
        viewModel = DealListViewModel(dealService: service)
    }

    override func tearDown() {
        viewModel = nil
        mockService = nil
        cancellables.removeAll()
        super.tearDown()
    }

    func testLoadDealsSuccess() async {
        guard let viewModel = viewModel,
              let mockService = mockService else {
            XCTFail("Dependencies not initialized")
            return
        }

        mockService.dealsToReturn = DealResponse(products: [Deal.mock(id: 1)])

        let expectation = XCTestExpectation(description: "Deals loaded")

        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .loaded(let deals) = state {
                    XCTAssertEqual(deals.count, 1)
                    XCTAssertEqual(deals.first?.id, 1)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        await viewModel.loadData()
        await fulfillment(of: [expectation], timeout: 2)
    }

    func testLoadDealsEmpty() async {
        guard let viewModel = viewModel,
              let mockService = mockService else {
            XCTFail("Dependencies not initialized")
            return
        }

        mockService.dealsToReturn = DealResponse(products: [])

        let expectation = XCTestExpectation(description: "Empty state")

        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .empty = state {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.loadData()
        await fulfillment(of: [expectation], timeout: 2)
    }

    func testLoadDealsFailure() async {
        guard let viewModel = viewModel,
              let mockService = mockService else {
            XCTFail("Dependencies not initialized")
            return
        }

        mockService.shouldFail = true

        let expectation = XCTestExpectation(description: "Failure state")

        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .failed = state {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.loadData()
        await fulfillment(of: [expectation], timeout: 2)
    }

    func testSelectDealPublishesRoute() async {
        guard let viewModel = viewModel else {
            XCTFail("ViewModel not available")
            return
        }

        let expectation = XCTestExpectation(description: "Navigate to detail")

        let deal = Deal.mock(id: 10)

        viewModel.routePublisher
            .sink { route in
                if case .showDealDetail(let id) = route {
                    XCTAssertEqual(id, 10)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.selectDeal(deal)
        await fulfillment(of: [expectation], timeout: 1)
    }
}
