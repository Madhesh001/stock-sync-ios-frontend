import SwiftUI

struct SplashView: View {
    @Binding var path: NavigationPath

    @State private var goNext = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue, Color.blue.opacity(0.85)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {

                Spacer()

                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.white.opacity(0.15))
                    .frame(width: 120, height: 120)
                    .overlay(
                        Image(systemName: "cube.box")
                            .font(.system(size: 50))
                            .foregroundColor(.white)
                    )

                Text("StockSync")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Text("Smart Inventory & Sales Manager")
                    .foregroundColor(.white.opacity(0.9))

                Spacer()

                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .scaleEffect(1.3)

                Spacer().frame(height: 40)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                goNext = true
            }
        }
        .fullScreenCover(isPresented: $goNext) {
            WelcomeView(path: $path)
        }
    }
}
