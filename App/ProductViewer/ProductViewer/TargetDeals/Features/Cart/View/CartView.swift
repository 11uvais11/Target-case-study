import SwiftUI

struct CartView<ViewModel: CartViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel

    var body: some View {
        VStack(spacing: 0) {
            UnifiedNavBarView(config: NavBarConfig(
                title: "Your Cart",
                showBackButton: true,
                onBack: {
                    viewModel.goBack()
                }
            ))

            contentView
                .withStateOverlay(viewModel.state)

            if case let .loaded(items) = viewModel.state {
                if let items = items as? [CartItem], !items.isEmpty {
                    HStack {
                        Text("Total:")
                            .font(.headline)
                        Spacer()
                        Text(viewModel.totalPrice)
                            .font(.headline)
                    }
                    .padding()
                    .background(Color(UIColor.systemGray6))
                }
            }
        }
    }

    // MARK: - Main Content Area
    @ViewBuilder
    private var contentView: some View {
        if case let .loaded(items) = viewModel.state {
            if let items = items as? [CartItem], !items.isEmpty {
                List {
                    ForEach(items) { item in
                        CartRowView(
                            item: item,
                            onIncrease: {
                                viewModel.increaseQuantity(of: item.id)
                            },
                            onDecrease: {
                                viewModel.decreaseQuantity(of: item.id)
                            }
                        )
                    }
                }
                .listStyle(PlainListStyle())
            } else {
                EmptyStateView()
            }
        }
    }
}
