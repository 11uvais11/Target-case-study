import XCTest
import Combine
@testable import ProductViewer

final class CartViewModelTests: XCTestCase {

    private var viewModel: CartViewModel?
    private var cancellables: Set<AnyCancellable> = []

    override func setUp() {
        super.setUp()
        viewModel = CartViewModel()
        cancellables = []
    }

    override func tearDown() {
        viewModel = nil
        cancellables.removeAll()
        super.tearDown()
    }

    func testAddItemSetsLoadedState() {
        guard let viewModel = viewModel else {
            XCTFail("ViewModel not initialized")
            return
        }

        let item = DealDetail.mock()
        let expectation = XCTestExpectation(description: "Should load cart with item")

        viewModel.$state
            .dropFirst()
            .sink { state in
                if case .loaded(let items) = state {
                    XCTAssertEqual(items.count, 1)
                    XCTAssertEqual(items.first?.id, item.id)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.add(item: item)
        wait(for: [expectation], timeout: 1)
    }

    func testIncreaseQuantityManually() {
        guard let viewModel = viewModel else {
            XCTFail("ViewModel not initialized")
            return
        }

        let item = DealDetail.mock()
        viewModel.add(item: item)
        viewModel.increaseQuantity(of: item.id)

        guard case .loaded(let items) = viewModel.state else {
            XCTFail("Expected loaded state")
            return
        }

        XCTAssertEqual(items.first?.quantity, 2)
    }

    func testDecreaseQuantityDecreasesQty() {
        guard let viewModel = viewModel else {
            XCTFail("ViewModel not initialized")
            return
        }

        let item = DealDetail.mock()
        viewModel.add(item: item)
        viewModel.increaseQuantity(of: item.id)
        viewModel.decreaseQuantity(of: item.id)

        guard case .loaded(let items) = viewModel.state else {
            XCTFail("Expected loaded state")
            return
        }

        XCTAssertEqual(items.first?.quantity, 1)
    }

    func testDecreaseQuantityRemovesItem() {
        guard let viewModel = viewModel else {
            XCTFail("ViewModel not initialized")
            return
        }

        let item = DealDetail.mock()
        let expectation = XCTestExpectation(description: "Should become empty")

        viewModel.$state
            .dropFirst(2)
            .sink { state in
                if case .empty = state {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.add(item: item)
        viewModel.decreaseQuantity(of: item.id)
        wait(for: [expectation], timeout: 1)
    }

    func testTotalPriceCalculation() {
        guard let viewModel = viewModel else {
            XCTFail("ViewModel not initialized")
            return
        }

        let item = DealDetail.mock(price: 150)
        viewModel.add(item: item)

        XCTAssertEqual(viewModel.totalPrice, "$1.50")
    }

    func testGoBackPublishesRoute() {
        guard let viewModel = viewModel else {
            XCTFail("ViewModel not initialized")
            return
        }

        let expectation = XCTestExpectation(description: "Should trigger .back route")

        viewModel.routePublisher
            .sink { route in
                if case .back = route {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        viewModel.goBack()
        wait(for: [expectation], timeout: 1)
    }
}
