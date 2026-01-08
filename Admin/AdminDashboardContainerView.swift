import SwiftUI

struct AdminDashboardContainerView: View {

    @Binding var path: NavigationPath
    @State private var selectedTab = 0
    @State private var showSideMenu = false

    var body: some View {
        ZStack {

            // 🔹 MAIN TABS
            TabView(selection: $selectedTab) {

                // 🏠 HOME
                AdminDashboardView(
                    showMenu: $showSideMenu,
                    path: $path
                )
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)

                // 📦 PRODUCTS
                AdminProductsView(path: $path)
                    .tabItem {
                        Label("Products", systemImage: "cube.box")
                    }
                    .tag(1)

                // 📊 ANALYTICS
                AdminAnalyticsView()
                    .tabItem {
                        Label("Analytics", systemImage: "chart.bar")
                    }
                    .tag(2)

                // 👤 PROFILE
                AdminProfileView(path: $path) {
                    // Logout → back to Welcome
                    path = NavigationPath()
                }
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(3)
            }

            // ☰ SIDE MENU OVERLAY (ONLY HERE)
            if showSideMenu {
                AdminSideMenuView(
                    showMenu: $showSideMenu,
                    selectedTab: $selectedTab,
                    path: $path,
                    onLogout: {
                        path = NavigationPath()
                    }
                )
                .zIndex(1)
            }
        }
    }
}
