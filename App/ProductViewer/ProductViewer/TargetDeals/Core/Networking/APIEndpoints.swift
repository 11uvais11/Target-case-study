import Foundation

enum APIEndpoints {
    static let baseURL = "https://api.target.com/mobile_case_study_deals/v1"

    static var deals: URL? {
        return URL(string: "\(baseURL)/deals")
    }

    static func dealDetail(for id: Int) -> URL? {
        return URL(string: "\(baseURL)/deals/\(id)")
    }
}
