import SwiftUI

struct DealDetailView: View {
    @ObservedObject var viewModel: DealDetailViewModel

    var body: some View {
        VStack(spacing: 0) {
            
            UnifiedNavBarView(
                config: NavBarConfig(
                    title: "Deal Details",
                    showBackButton: true,
                    onBack: viewModel.backToList
                )
            )
            .hidesNativeNavigationBar()
            
            contentView
                .withStateOverlay(viewModel.state)

            if case .loaded = viewModel.state {
                BottomBarView(
                    title: "Add to Cart",
                    backgroundColor: Color(uiColor: .targetRed),
                    action: {
                        if case .loaded(let detail) = viewModel.state {
                            viewModel.addToCart(deal: detail)
                        }
                    }
                )
                .clipShape(RoundedCorner(radius: 16, corners: [.topLeft, .topRight]))
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: -2)
            }
        }
        .onAppear {
            viewModel.loadData()
        }
        .background(Color(uiColor: .background))
    }

    private var contentView: some View {
        Group {
            switch viewModel.state {
            case .loaded(let detail):
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        AsyncImage(url: URL(string: detail.imageUrl ?? "")) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 200)
                                    .clipped()
                            default:
                                Color.gray.frame(height: 200)
                            }
                        }

                        Text(detail.title ?? "")
                            .font(Font(UIFont.Details.title))
                            .foregroundColor(Color(uiColor: .grayDarkest))

                        Text("Price: \(detail.salePrice?.displayString ?? "")")
                            .font(Font(UIFont.medium))
                            .foregroundColor(Color(uiColor: .targetTextGreen))

                        Text("Regular: \(detail.regularPrice?.displayString ?? "")")
                            .font(Font(UIFont.medium))
                            .foregroundColor(Color(uiColor: .grayMedium))

                        if let aisle = detail.aisle {
                            Text("In Aisle: \(aisle)")
                                .font(Font(UIFont.small))
                                .foregroundColor(Color(uiColor: .textLightGray))
                        }

                        if let description = detail.description {
                            Text(description)
                                .font(Font(UIFont.Details.copy2))
                                .foregroundColor(Color(uiColor: .grayDarkest))
                                .padding(.top, 8)
                        }

                        Spacer()
                    }
                    .padding()
                }

            default:
                Spacer()
            }
        }
    }
}
