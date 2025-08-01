import Foundation

final class NetworkService: NetworkServiceProtocol {
    private let retryLimit = 2
    private let timeoutInterval: TimeInterval = 15
    private var tasks: [URLSessionTask] = []
    private let circuitBreaker = CircuitBreaker()

    func request<T: Decodable>(_ request: APIRequest, responseType: T.Type) async throws -> T {
        if circuitBreaker.isOpen {
            throw APIError.circuitBreakerOpen
        }

        var components = URLComponents(url: request.url, resolvingAgainstBaseURL: false)
        components?.queryItems = request.queryItems

        guard let finalURL = components?.url else {
            throw APIError.invalidURL
        }

        var urlRequest = URLRequest(url: finalURL)
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.httpBody = request.body
        urlRequest.timeoutInterval = timeoutInterval

        request.headers?.forEach { key, value in
            urlRequest.setValue(value, forHTTPHeaderField: key)
        }

        var lastError: Error = APIError.unknown

        for attempt in 0...retryLimit {
            do {
                let (data, response) = try await URLSession.shared.data(for: urlRequest)

                guard let httpResponse = response as? HTTPURLResponse,
                      200..<300 ~= httpResponse.statusCode else {
                    throw APIError.statusCode((response as? HTTPURLResponse)?.statusCode ?? -1)
                }

                circuitBreaker.reset()
                return try JSONDecoder().decode(T.self, from: data)

            } catch let error as URLError where error.code == .timedOut {
                print("[Retry Attempt \(attempt)] Timed out")
                circuitBreaker.trackFailure()
                lastError = APIError.timeout
                try? await Task.sleep(nanoseconds: UInt64(pow(2.0, Double(attempt)) * 500_000_000))

            } catch let error as APIError {
                if case .network = error {
                    circuitBreaker.trackFailure()
                }
                throw error

            } catch {
                print("[Retry Attempt \(attempt)] Network error: \(error.localizedDescription)")
                circuitBreaker.trackFailure()
                lastError = APIError.network(error)
                try? await Task.sleep(nanoseconds: UInt64(pow(2.0, Double(attempt)) * 500_000_000))
            }
        }

        throw lastError
    }

    func cancelAllRequests() {
        tasks.forEach { $0.cancel() }
        tasks.removeAll()
    }
}
