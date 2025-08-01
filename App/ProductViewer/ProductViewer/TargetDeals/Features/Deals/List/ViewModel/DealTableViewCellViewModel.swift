import Foundation
import UIKit

struct DealTableViewCellViewModel: DealCellPresentable {
    var imageUrl: String?
    let id: Int
    let salePrice: String
    let regularPrice: String
    let title: String
    let stockStatusAttributed: NSAttributedString
    let hasSale: Bool

    init(deal: Deal) {
        self.id = deal.id ?? 0
        self.imageUrl = deal.imageUrl ?? ""
        self.title = deal.title ?? ""

        // If salePrice exists, show it
        if let sale = deal.salePrice?.displayString,
           let reg = deal.regularPrice?.displayString {
            self.salePrice = sale
            self.regularPrice = "reg. \(reg)"
            self.hasSale = true
        } else {
            // Fallback: show regular as main red price
            self.salePrice = deal.regularPrice?.displayString ?? ""
            self.regularPrice = ""
            self.hasSale = false
        }

        let attr = NSMutableAttributedString(string: "In stock ", attributes: [
            .foregroundColor: UIColor.systemGreen,
            .font: UIFont.systemFont(ofSize: 12)
        ])
        attr.append(NSAttributedString(string: "in aisle \(deal.aisle ?? "")", attributes: [
            .foregroundColor: UIColor.black,
            .font: UIFont.systemFont(ofSize: 12)
        ]))
        self.stockStatusAttributed = attr
    }
}
