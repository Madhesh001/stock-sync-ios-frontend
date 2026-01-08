import SwiftUI

struct StaffDashboardView: View {

    @State private var showLogoutAlert = false
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 0) {

            // 🔝 HEADER
            HStack(spacing: 12) {

                Image(systemName: "person.fill")
                    .foregroundColor(.white)
                    .frame(width: 36, height: 36)
                    .background(Color.gray)
                    .cornerRadius(10)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Staff Dashboard")
                        .font(.headline)

                    Text("Staff Access")
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.gray.opacity(0.15))
                        .cornerRadius(6)
                }

                Spacer()

                // 🔴 LOGOUT ICON
                Button {
                    showLogoutAlert = true
                } label: {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.primary)
                }
                .alert("Log Out?", isPresented: $showLogoutAlert) {

                    Button("Cancel", role: .cancel) { }

                    Button("Log Out", role: .destructive) {
                        // ✅ Reset navigation on logout
                        path = NavigationPath()
                    }

                } message: {
                    Text("Are you sure you want to log out?")
                }
            }
            .padding()
            .background(Color.white)

            // 📄 CONTENT
            ScrollView {
                VStack(spacing: 16) {

                    Button {
                        path.append(RootManager.sellProduct)
                    } label: {
                        dashboardCard(
                            title: "Sell Product",
                            subtitle: "Sell product to customer",
                            icon: "cube.box.fill",
                            iconColor: .red
                        )
                    }

                    Button {
                        path.append(RootManager.addProduct)
                    } label: {
                        dashboardCard(
                            title: "Add Product",
                            subtitle: "Register new inventory items into the system.",
                            icon: "plus.app.fill",
                            iconColor: .green
                        )
                    }

                    Button {
                        path.append(RootManager.viewProduct)
                    } label: {
                        dashboardCard(
                            title: "View Products",
                            subtitle: "Browse, search, and filter the complete product catalog.",
                            icon: "cube.box",
                            iconColor: .purple
                        )
                    }

                }
                .padding()
            }
        }
        .background(Color(.systemGroupedBackground))
        // ✅ HIDE BACK BUTTON (IMPORTANT)
        .navigationBarBackButtonHidden(true)
    }

    // 🔹 DASHBOARD CARD
    private func dashboardCard(
        title: String,
        subtitle: String,
        icon: String,
        iconColor: Color
    ) -> some View {

        HStack(spacing: 16) {

            Image(systemName: icon)
                .foregroundColor(.white)
                .frame(width: 44, height: 44)
                .background(iconColor)
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .fontWeight(.semibold)

                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 6)
    }
}
