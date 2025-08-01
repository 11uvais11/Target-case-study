import SwiftUI

struct EmptyStateView: View {
    var title: String = "No Data"
    var subtitle: String = "There’s nothing to show right now."

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "tray")
                .resizable()
                .frame(width: 48, height: 48)
                .foregroundColor(.gray)

            Text(title)
                .font(.headline)

            Text(subtitle)
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(Color(.systemBackground).opacity(0.6))
    }
}
