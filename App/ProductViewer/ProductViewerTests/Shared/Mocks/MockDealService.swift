import Foundation
@testable import ProductViewer

enum MockError: Error, Equatable {
    case somethingWentWrong
}

enum DealServiceMockError: Error, Equatable {
    case invalidID
}

// MARK: - Mock Services

final class MockDealService: DealServiceProtocol {
    var shouldFail = false
    var errorToThrow: Error?

    var dealDetailToReturn: DealDetail = DealDetail.mock()
    var dealsToReturn: DealResponse = DealResponse(products: [Deal.mock()])

    func fetchDealDetail(for id: Int) async throws -> DealDetail {
        if shouldFail { throw errorToThrow ?? MockError.somethingWentWrong }
        if id == 999 { throw DealServiceMockError.invalidID }
        return dealDetailToReturn
    }

    func fetchDeals() async throws -> DealResponse {
        if shouldFail { throw errorToThrow ?? MockError.somethingWentWrong }
        return dealsToReturn
    }
}
