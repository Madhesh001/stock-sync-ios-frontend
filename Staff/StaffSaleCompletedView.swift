import SwiftUI

struct StaffSaleCompletedView: View {

    let productName: String
    let quantity: Int
    let remainingStock: Int
    @Binding var path: NavigationPath
    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            // ✅ Success Icon
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)

            Text("Sale Completed!")
                .font(.title2)
                .fontWeight(.bold)

            Text("The product has been sold successfully.")
                .font(.subheadline)
                .foregroundColor(.gray)

            // 📦 Summary Card
            VStack(alignment: .leading, spacing: 12) {

                infoRow(title: "Product", value: productName)
                infoRow(title: "Quantity Sold", value: "\(quantity)")
                infoRow(title: "Remaining Stock", value: "\(remainingStock)")

            }
            .padding()
            .background(Color.white)
            .cornerRadius(18)
            .padding(.top, 12)

            Spacer()

            // 🔙 Back to Home Button
            Button {
                path = NavigationPath()
                path.append(RootManager.staffDashboard)
            } label: {
                Text("Back to Home")
                    .fontWeight(.semibold)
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

    // MARK: - Info Row
    private func infoRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
    }

    // MARK: - Navigate to Home
    private func navigateToHome() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {

            window.rootViewController =
            UIHostingController(rootView: StaffDashboardView(path:$path))

            window.makeKeyAndVisible()
        }
    }
}
