import SwiftUI

struct ViewStateOverlayModifier<T>: ViewModifier {
    let state: LoadableState<T>
    var retry: (() -> Void)? = nil

    @ViewBuilder
    func overlayView() -> some View {
        switch state {
        case .loading:
            LoaderView()
        case .failed(let error):
            ErrorStateView(message: error.localizedDescription, retryAction: retry)
        case .empty:
            EmptyStateView()
        default:
            EmptyView()
        }
    }

    func body(content: Content) -> some View {
        ZStack {
            content
            overlayView()
        }
    }
}

extension View {
    func withStateOverlay<T>(_ state: LoadableState<T>, retry: (() -> Void)? = nil) -> some View {
        self.modifier(ViewStateOverlayModifier(state: state, retry: retry))
    }
}

