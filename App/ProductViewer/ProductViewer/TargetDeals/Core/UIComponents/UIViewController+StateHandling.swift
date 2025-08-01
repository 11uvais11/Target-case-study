import UIKit
import SwiftUI

extension UIViewController {
    func updateStateOverlay<T>(for state: LoadableState<T>, retry: (() -> Void)? = nil) {
        removeStateOverlay()

        let overlayView: UIView? = {
            switch state {
            case .loading:
                return hosting(LoaderView())
            case .failed(let error):
                return hosting(ErrorStateView(message: error.localizedDescription, retryAction: retry))
            case .empty:
                return hosting(EmptyStateView())
            default:
                return nil
            }
        }()

        if let overlay = overlayView {
            overlay.tag = 9999
            overlay.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(overlay)
            NSLayoutConstraint.activate([
                overlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                overlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                overlay.topAnchor.constraint(equalTo: view.topAnchor),
                overlay.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            ])
        }
    }

    private func removeStateOverlay() {
        view.viewWithTag(9999)?.removeFromSuperview()
    }

    private func hosting<Content: View>(_ view: Content) -> UIView {
        let host = UIHostingController(rootView: view)
        host.view.backgroundColor = .clear 
        return host.view
    }
}
