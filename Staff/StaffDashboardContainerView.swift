import SwiftUI

struct StaffDashboardContainerView: View {

    @Binding var path: NavigationPath
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {

            // 🏠 HOME TAB
            StaffDashboardView(path: $path)
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }
                .tag(0)

            // 👤 PROFILE TAB
            StaffProfileView(path: $path)
                .tabItem {
                    Image(systemName: "person")
                    Text("Profile")
                }
                .tag(1)
        }
    }
}
