import SwiftUI

struct RootView: View {

    @Binding var path: NavigationPath
    @State private var showWelcome = false

    var body: some View {
        ZStack {

            if showWelcome {
                // NEXT SCREEN → Welcome
                WelcomeView(path: $path)
            } else {
                // FIRST SCREEN → Splash
                SplashView(path: $path)
            }
        }
        .onAppear {
            // Splash → Welcome after delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation {
                    showWelcome = true
                }
            }
        }
    }
}
