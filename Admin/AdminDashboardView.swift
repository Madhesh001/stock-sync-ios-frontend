import SwiftUI

struct AdminDashboardView: View {

    @Binding var showMenu: Bool
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 0) {

            // 🔹 CUSTOM TOP BAR (REPLACES TOOLBAR)
            HStack {
                Button {
                    withAnimation {
                        showMenu.toggle()
                    }
                } label: {
                    Image(systemName: "line.3.horizontal")
                        .font(.title2)
                        .foregroundColor(.primary)
                }

                Spacer()

                Text("Dashboard")
                    .font(.headline)

                Spacer()

                Button {
                    path.append(RootManager.notifications)
                } label: {
                    Image(systemName: "bell")
                        .font(.title2)
                }

            }
            .padding()
            .background(Color(.systemBackground))

            // 🔹 DASHBOARD CONTENT (UNCHANGED)
            ScrollView {
                VStack(spacing: 16) {

                    LazyVGrid(columns: [GridItem(), GridItem()], spacing: 16) {

                        Button {
                            path.append(RootManager.adminProducts)
                        } label: {
                            DashboardStatCard(
                                icon: "cube.box",
                                iconColor: .blue,
                                value: "248",
                                title: "Total Products"
                            )
                        }
                        .buttonStyle(.plain)

                        Button {
                            path.append(RootManager.adminLowStock)
                        } label: {
                            DashboardStatCard(
                                icon: "exclamationmark.triangle",
                                iconColor: .orange,
                                value: "12",
                                title: "Low Stock"
                            )
                        }
                        .buttonStyle(.plain)

                        Button {
                            path.append(RootManager.adminOutOfStock)
                        } label: {
                            DashboardStatCard(
                                icon: "xmark.circle",
                                iconColor: .red,
                                value: "5",
                                title: "Out of Stock"
                            )
                        }
                        .buttonStyle(.plain)

                        Button {
                            path.append(RootManager.adminCategories)
                        } label: {
                            DashboardStatCard(
                                icon: "square.grid.2x2",
                                iconColor: .purple,
                                value: "8",
                                title: "Categories"
                            )
                        }
                        .buttonStyle(.plain)
                    }

                    Button("+ Add Product") {
                        path.append(RootManager.adminAddProduct)
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Scan Product") {
                        path.append(RootManager.adminScanProduct)
                    }
                    .buttonStyle(.bordered)
                }
                .padding()
            }
        }
    }
}
