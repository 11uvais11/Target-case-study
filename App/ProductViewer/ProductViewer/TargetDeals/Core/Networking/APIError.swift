import Foundation

enum APIError: Error, LocalizedError, Equatable {
    case invalidURL
    case network(Error)
    case decoding(Error)
    case statusCode(Int)
    case api(String)
    case timeout
    case circuitBreakerOpen
    case unknown

    static func == (lhs: APIError, rhs: APIError) -> Bool {
        switch (lhs, rhs) {
        case (.invalidURL, .invalidURL),
             (.unknown, .unknown),
             (.timeout, .timeout),
             (.circuitBreakerOpen, .circuitBreakerOpen):
            return true
        case let (.statusCode(a), .statusCode(b)):
            return a == b
        case let (.api(a), .api(b)):
            return a == b
        case (.network, .network), (.decoding, .decoding):
            return true
        default:
            return false
        }
    }

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL."
        case .network(let err): return "Network Error: \(err.localizedDescription)"
        case .decoding(let err): return "Failed to decode: \(err.localizedDescription)"
        case .statusCode(let code): return "Server error with status code: \(code)"
        case .api(let msg): return "API Error: \(msg)"
        case .timeout: return "The request timed out."
        case .circuitBreakerOpen: return "Circuit breaker is open. Please try again later."
        case .unknown: return "An unknown error occurred."
        }
    }
}

