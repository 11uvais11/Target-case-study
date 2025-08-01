import Foundation

protocol DealCellPresentable {
    var id: Int { get }
    var imageUrl: String? { get }
    var salePrice: String { get }
    var regularPrice: String { get }
    var title: String { get }
    var stockStatusAttributed: NSAttributedString { get }
}
