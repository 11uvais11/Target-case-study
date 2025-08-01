import Foundation

final class CircuitBreaker {
    private(set) var failureCount = 0
    private let threshold = 3
    private let cooldownPeriod: TimeInterval = 30
    private var lastFailureTime: Date?

    var isOpen: Bool {
        if let lastFailureTime = lastFailureTime {
            if Date().timeIntervalSince(lastFailureTime) < cooldownPeriod {
                return failureCount >= threshold
            } else {
                reset()
                return false
            }
        }
        return false
    }

    func trackFailure() {
        failureCount += 1
        lastFailureTime = Date()
    }

    func reset() {
        failureCount = 0
        lastFailureTime = nil
    }
}

