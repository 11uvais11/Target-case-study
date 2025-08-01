import Foundation

protocol DealServiceProtocol {
    func fetchDeals() async throws -> DealResponse
    func fetchDealDetail(for id: Int) async throws -> DealDetail
}
