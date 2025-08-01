import Foundation

final class DealService: DealServiceProtocol {
    private let networkService: NetworkServiceProtocol

    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
    }

    func fetchDeals() async throws -> DealResponse {
        guard let url = APIEndpoints.deals else {
            throw APIError.invalidURL
        }

        let request = APIRequest(
            url: url,
            method: .get,
            headers: nil,
            body: nil,
            queryItems: nil
        )
        return try await networkService.request(request, responseType: DealResponse.self)
    }

    func fetchDealDetail(for id: Int) async throws -> DealDetail {
        guard let url = APIEndpoints.dealDetail(for: id) else {
            throw APIError.invalidURL
        }

        let request = APIRequest(
            url: url,
            method: .get,
            headers: nil,
            body: nil,
            queryItems: nil
        )
        return try await networkService.request(request, responseType: DealDetail.self)
    }
}
