import Foundation

protocol NetworkServiceProtocol {
    func request<T: Decodable>(_ request: APIRequest, responseType: T.Type) async throws -> T
    func cancelAllRequests()
}
