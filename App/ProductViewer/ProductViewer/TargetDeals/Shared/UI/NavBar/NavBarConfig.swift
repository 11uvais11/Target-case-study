import UIKit

struct NavBarConfig {
    let title: String
    let showBackButton: Bool
    let backButtonColor: UIColor = .red
    let onBack: (() -> Void)?
}
