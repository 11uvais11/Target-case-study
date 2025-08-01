struct DealResponse: Codable {
    let products: [Deal]?
}

// MARK: - Individual Deal
struct Deal: Codable, Identifiable {
    let id: Int?
    let title: String?
    let description: String?
    let imageUrl: String?
    let aisle: String?
    let availability: String?
    let fulfillment: String?
    let regularPrice: Price?
    let salePrice: Price?

    enum CodingKeys: String, CodingKey {
        case id, title, description, aisle, fulfillment, availability
        case imageUrl = "image_url"
        case regularPrice = "regular_price"
        case salePrice = "sale_price"
    }
}

// MARK: - Price Model
struct Price: Codable {
    let amountInCents: Int?
    let currencySymbol: String?
    let displayString: String?

    enum CodingKeys: String, CodingKey {
        case amountInCents = "amount_in_cents"
        case currencySymbol = "currency_symbol"
        case displayString = "display_string"
    }
}
