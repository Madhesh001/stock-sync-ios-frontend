import SwiftUI

struct AdminSideMenuView: View {

    @Binding var showMenu: Bool
    @Binding var selectedTab: Int
    @Binding var path: NavigationPath

    let onLogout: () -> Void

    @State private var showLogoutConfirm = false

    var body: some View {
        ZStack(alignment: .leading) {

            // 🔲 Background overlay
            Color.black.opacity(0.3)
                .ignoresSafeArea()
                .onTapGesture { showMenu = false }

            VStack(alignment: .leading, spacing: 20) {

                // 👤 PROFILE HEADER
                HStack(spacing: 12) {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 44, height: 44)
                        .overlay(
                            Text("JD")
                                .foregroundColor(.white)
                                .fontWeight(.bold)
                        )

                    VStack(alignment: .leading, spacing: 2) {
                        Text("John Doe")
                            .font(.headline)
                        Text("Admin")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }

                Divider()

                // 📋 MENU ITEMS
                menuButton("Dashboard", "square.grid.2x2") {
                    selectedTab = 0
                }

                menuButton("Products", "cube.box") {
                    selectedTab = 1
                }

                menuButton("Categories", "square.grid.3x3") {
                    path.append(RootManager.adminCategories)
                }

                menuButton("Low Stock", "exclamationmark.triangle") {
                    path.append(RootManager.adminLowStock)
                }

                menuButton("Out of Stock", "xmark.circle") {
                    path.append(RootManager.adminOutOfStock)
                }

                menuButton("Reports / Analytics", "chart.line.uptrend.xyaxis") {
                    selectedTab = 2
                }

                menuButton("AI Insights", "lightbulb") {
                    path.append(RootManager.aiInsights)
                }

                menuButton("Users", "person.2") {
                    path.append(RootManager.usersList)
                }


                menuButton("Settings", "gearshape") {
                    selectedTab = 3
                }

                menuButton("Backup & Restore", "cloud") {
                    path.append(RootManager.backupRestore)
                }

                Spacer()

                // 🔴 LOGOUT BUTTON
                Button {
                    showLogoutConfirm = true
                } label: {
                    Text("Logout")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding()
            .frame(width: 260)
            .background(Color.white)
            .offset(x: showMenu ? 0 : -300)
            .animation(.easeInOut(duration: 0.25), value: showMenu)
        }

        // ❗ Logout Confirmation Alert
        .alert("Logout", isPresented: $showLogoutConfirm) {
            Button("Cancel", role: .cancel) { }
            Button("Logout", role: .destructive) {
                showMenu = false
                onLogout()
            }
        } message: {
            Text("Are you sure you want to logout?")
        }
    }

    // MARK: - Menu Button Helper
    private func menuButton(
        _ title: String,
        _ icon: String,
        action: @escaping () -> Void
    ) -> some View {
        Button {
            showMenu = false
            action()
        } label: {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .frame(width: 22)
                Text(title)
                Spacer()
            }
            .foregroundColor(.black)
        }
    }
}
