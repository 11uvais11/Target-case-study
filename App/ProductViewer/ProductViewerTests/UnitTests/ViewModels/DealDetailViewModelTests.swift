
import XCTest
import Combine
@testable import ProductViewer

final class DealDetailViewModelTests: XCTestCase {

    private var viewModel: DealDetailViewModel!
    private var mockService: MockDealService!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()
        mockService = MockDealService()
        viewModel = DealDetailViewModel(dealID: 1, dealService: mockService)
    }

    override func tearDown() {
        viewModel = nil
        mockService = nil
        cancellables.removeAll()
        super.tearDown()
    }

    func testLoadDataSuccess() async {
        let expectation = XCTestExpectation(description: "Should load deal detail")

        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .loaded(let deal) = state {
                    XCTAssertEqual(deal.id, 1)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.loadData()
        await fulfillment(of: [expectation], timeout: 2.0)
    }

    func testLoadDataFailure() async {
        mockService.shouldFail = true
        let expectation = XCTestExpectation(description: "Should fail to load deal detail")

        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .failed = state {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.loadData()
        await fulfillment(of: [expectation], timeout: 2.0)
    }

    func testLoadDataFailsWithSpecificError() async {
        mockService.shouldFail = true
        mockService.errorToThrow = MockError.somethingWentWrong

        let expectation = XCTestExpectation(description: "Should fail with specific error")

        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .failed(let error) = state,
                   let mockError = error as? MockError,
                   mockError == .somethingWentWrong {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.loadData()
        await fulfillment(of: [expectation], timeout: 2.0)
    }

    func testLoadDataFailsForInvalidDealID() async {
        mockService.shouldFail = false
        mockService.errorToThrow = DealServiceMockError.invalidID

        let invalidIDViewModel = DealDetailViewModel(dealID: 999, dealService: mockService)
        self.viewModel = invalidIDViewModel

        let expectation = XCTestExpectation(description: "Should fail with invalid ID error")

        invalidIDViewModel.$state
            .dropFirst()
            .sink { state in
                if case .failed(let error) = state,
                   let err = error as? DealServiceMockError,
                   err == .invalidID {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        invalidIDViewModel.loadData()
        await fulfillment(of: [expectation], timeout: 2.0)
    }

    func testAddToCartPublishesRoute() {
        let expectation = XCTestExpectation(description: "Should route to cart")

        let expectedDeal = mockService.dealDetailToReturn

        viewModel.routePublisher
            .sink { route in
                if case .cart(let deal) = route {
                    XCTAssertEqual(deal.id, expectedDeal.id)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.addToCart(deal: expectedDeal)
        wait(for: [expectation], timeout: 1.0)
    }

    func testBackToListPublishesRoute() {
        let expectation = XCTestExpectation(description: "Should route back")

        viewModel.routePublisher
            .sink { route in
                if case .back = route {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.backToList()
        wait(for: [expectation], timeout: 1.0)
    }
}
