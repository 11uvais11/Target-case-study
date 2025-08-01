import XCTest
@testable import ProductViewer

final class DealServiceTests: XCTestCase {
    
    private var service: DealService!
    private var mockNetworkService: MockNetworkService!

    override func setUp() {
        super.setUp()
        mockNetworkService = MockNetworkService()
        service = DealService(networkService: mockNetworkService)
    }

    override func tearDown() {
        service = nil
        mockNetworkService = nil
        super.tearDown()
    }

    func test_fetchDeals_successfully_returnsProducts() async throws {
        let expectedDeals = DealResponse(products: [Deal.mock()])
        mockNetworkService.responseToReturn = try JSONEncoder().encode(expectedDeals)

        let result = try await service.fetchDeals()

        XCTAssertEqual(result.products?.count, 1)
        XCTAssertEqual(result.products?.first?.id, expectedDeals.products?.first?.id)
    }

    func test_fetchDeals_throwsError_onFailure() async {
        mockNetworkService.shouldThrow = true

        await assertThrowsErrorAsync {
            _ = try await self.service.fetchDeals()
        }
    }

    func test_fetchDealDetail_successfully_returnsDetail() async throws {
        let expectedDetail = DealDetail.mock()
        mockNetworkService.responseToReturn = try JSONEncoder().encode(expectedDetail)

        let result = try await service.fetchDealDetail(for: 1)

        XCTAssertEqual(result.id, expectedDetail.id)
        XCTAssertEqual(result.title, expectedDetail.title)
    }

    func test_fetchDealDetail_throwsError_onFailure() async {
        mockNetworkService.shouldThrow = true
        
        await assertThrowsErrorAsync {
            _ = try await self.service.fetchDealDetail(for: 1)
        }
    }

    // MARK: - Custom Async Assertions

    func assertThrowsErrorAsync(
        _ expression: @escaping () async throws -> Void,
        file: StaticString = #filePath,
        line: UInt = #line
    ) async {
        do {
            try await expression()
            XCTFail("Expected an error to be thrown", file: file, line: line)
        } catch {
            XCTAssertNotNil(error, "Error should not be nil", file: file, line: line)
        }
    }

    func assertThrowsSpecificErrorAsync<E: Error & Equatable>(
        expectedError: E,
        _ expression: @escaping () async throws -> Void,
        file: StaticString = #filePath,
        line: UInt = #line
    ) async {
        do {
            try await expression()
            XCTFail("Expected error \(expectedError) to be thrown", file: file, line: line)
        } catch let actualError as E {
            XCTAssertEqual(actualError, expectedError, "Error did not match expected", file: file, line: line)
        } catch {
            XCTFail("Unexpected error thrown: \(error)", file: file, line: line)
        }
    }
}
