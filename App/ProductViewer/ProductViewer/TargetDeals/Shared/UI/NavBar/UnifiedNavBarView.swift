import SwiftUI

struct UnifiedNavBarView: View {
    let config: NavBarConfig

    var body: some View {
        HStack {
            if config.showBackButton {
                Button(action: {
                    config.onBack?()
                }) {
                    Image(systemName: "arrow.left")
                        .foregroundColor(Color(config.backButtonColor))
                        .padding(.leading)
                }
            } else {
                Spacer().frame(width: 44)
            }

            Spacer()

            Text(config.title)
                .font(.headline)
                .foregroundColor(.black)

            Spacer()

            Spacer().frame(width: 44)
        }
        .frame(height: 44)
        .background(Color.white)
        .overlay(Divider(), alignment: .bottom)
    }
}
