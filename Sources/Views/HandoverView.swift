import SwiftUI

struct HandoverView: View {
    let defenderName: String
    let onReady: () -> Void

    @State private var isPulsing = false

    var body: some View {
        VStack(spacing: 40) {
            VStack(spacing: 16) {
                Image(systemName: "arrow.left.arrow.right")
                    .font(.system(size: 60))
                    .foregroundStyle(.yellow)
                    .scaleEffect(isPulsing ? 1.1 : 1.0)

                Text("スマホを相手に渡してください")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)

                Text("\(defenderName) の番です")
                    .font(.headline)
                    .foregroundStyle(.yellow)
            }

            Button {
                onReady()
            } label: {
                Text("準備OK")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(.orange.gradient, in: RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal, 60)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                isPulsing = true
            }
        }
    }
}
