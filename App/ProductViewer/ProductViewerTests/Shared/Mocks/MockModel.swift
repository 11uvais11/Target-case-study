import Foundation
@testable import ProductViewer

// MARK: - Mock Models

extension Price {
    static func mock(amount: Int = 499, currency: String = "$") -> Price {
        Price(
            amountInCents: amount,
            currencySymbol: currency,
            displayString: "\(currency)\(String(format: "%.2f", Double(amount) / 100))"
        )
    }
}

extension Deal {
    static func mock(id: Int = 1, price: Int = 499) -> Deal {
        Deal(
            id: id,
            title: "Mock Deal",
            description: "This is a test mock deal",
            imageUrl: nil,
            aisle: "Mock Aisle",
            availability: "In Stock",
            fulfillment: "Online",
            regularPrice: Price.mock(amount: 699),
            salePrice: Price.mock(amount: price)
        )
    }
}

extension DealDetail {
    static func mock(id: Int = 1, price: Int = 150) -> DealDetail {
        DealDetail(
            id: id,
            title: "Mock Detail",
            description: "A good deal",
            imageUrl: nil,
            aisle: "A1",
            availabilityStatus: "Available",
            salePrice: Price.mock(amount: price),
            regularPrice: Price.mock(amount: price + 100)
        )
    }
}

