import Foundation

struct DealDetail: Codable, Identifiable {
    let id: Int?
    let title: String?
    let description: String?
    let imageUrl: String?
    let aisle: String?
    let availabilityStatus: String?
    let salePrice: Price?
    let regularPrice: Price?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case title = "title"
        case description = "description"
        case imageUrl = "image_url"
        case aisle = "aisle"
        case availabilityStatus = "availability_status"
        case salePrice = "sale_price"
        case regularPrice = "regular_price"
    }
}
