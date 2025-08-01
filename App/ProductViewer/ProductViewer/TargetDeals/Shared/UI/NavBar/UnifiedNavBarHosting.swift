import UIKit
import SwiftUI

class UnifiedNavBarHostingController: UIHostingController<AnyView> {

    init(config: NavBarConfig) {
        let navBarView = UnifiedNavBarView(config: config)
            .navigationBarTitle("", displayMode: .inline)
            .navigationBarHidden(true)

        super.init(rootView: AnyView(navBarView))
    }

    @objc required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
