import SwiftUI

struct StaffProductAddedSuccessView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            // ✅ Success Icon
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)

            Text("Product Added Successfully")
                .font(.title2)
                .fontWeight(.bold)

            Text("The product has been added to inventory.")
                .font(.subheadline)
                .foregroundColor(.gray)

            Spacer()

            // 🔙 Back to Home
            Button {
                navigateToHome()
            } label: {
                HStack {
                    Image(systemName: "house")
                    Text("Back to Home")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(14)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarBackButtonHidden(true)
    }

    // MARK: - Navigate to Staff Dashboard
    private func navigateToHome() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {

            window.rootViewController =
            UIHostingController(
                rootView: StaffDashboardView(path:$path)
            )

            window.makeKeyAndVisible()
        }
    }
}
