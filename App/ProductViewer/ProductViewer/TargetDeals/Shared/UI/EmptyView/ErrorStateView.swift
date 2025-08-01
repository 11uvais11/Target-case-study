import SwiftUI

struct ErrorStateView: View {
    var message: String
    var retryAction: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "xmark.octagon.fill")
                .resizable()
                .frame(width: 48, height: 48)
                .foregroundColor(.red)

            Text(message)
                .multilineTextAlignment(.center)
                .font(.headline)

            if let retry = retryAction {
                Button("Retry", action: retry)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(Color(.systemBackground).opacity(0.6))
    }
}
