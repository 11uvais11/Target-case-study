import Foundation
@testable import ProductViewer

final class MockNetworkService: NetworkServiceProtocol {
    var shouldThrow = false
    var responseToReturn: Data?
    var errorToThrow: Error?
    var capturedRequests: [APIRequest] = []

    func request<T>(_ request: APIRequest, responseType: T.Type) async throws -> T where T: Decodable {
        capturedRequests.append(request)
        if shouldThrow { throw errorToThrow ?? URLError(.notConnectedToInternet) }
        guard let data = responseToReturn else { throw APIError.unknown }
        return try JSONDecoder().decode(T.self, from: data)
    }

    func cancelAllRequests() {}
}
