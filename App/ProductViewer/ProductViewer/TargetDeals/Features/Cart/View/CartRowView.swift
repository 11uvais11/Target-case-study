import SwiftUI

struct CartRowView: View {
    let item: CartItemPresentable
    let onIncrease: () -> Void
    let onDecrease: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: item.imageUrl ?? "")) { image in
                image.resizable()
            } placeholder: {
                Color.gray.opacity(0.2)
            }
            .frame(width: 60, height: 60)
            .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title ?? "")
                    .font(Font(UIFont.medium))
                    .foregroundColor(Color(uiColor: .grayDarkest))

                Text(item.totalPrice)
                    .font(Font(UIFont.small))
                    .foregroundColor(Color(uiColor: .grayMedium))
            }

            Spacer()

            HStack(spacing: 8) {
                Button(action: onDecrease) {
                    Image(systemName: "minus.circle")
                        .font(.title2)
                        .foregroundColor(Color(uiColor: .targetRed))
                        .padding(4)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)

                Text("\(item.quantity ?? 1)")
                    .font(Font(UIFont.medium))
                    .frame(width: 30)
                    .foregroundColor(Color(uiColor: .grayDarkest))

                Button(action: onIncrease) {
                    Image(systemName: "plus.circle")
                        .font(.title2)
                        .foregroundColor(Color(uiColor: .targetRed))
                        .padding(4)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 8)
    }
}
