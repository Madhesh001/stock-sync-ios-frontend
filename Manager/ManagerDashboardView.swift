import SwiftUI

struct ManagerDashboardView: View {

    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 0) {

            // 🔝 HEADER
            HStack {
                HStack(spacing: 10) {
                    Image(systemName: "person.fill")
                        .frame(width: 36, height: 36)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Manager Dashboard")
                            .font(.headline)

                        Text("Manager Access")
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(Color.gray.opacity(0.15))
                            .cornerRadius(6)
                    }
                }

                Spacer()
            }
            .padding()
            .background(Color.white)

            // 📄 CONTENT
            ScrollView {
                VStack(spacing: 16) {

                    // 🔍 Scan Product
                    Button {
                        path.append("scan")
                    } label: {
                        HStack {
                            Image(systemName: "viewfinder")
                            Text("Scan Product")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.12))
                        .cornerRadius(14)
                    }

                    // ➕ Add Product
                    Button {
                        path.append(RootManager.addProduct)
                    } label: {
                        dashboardCard(
                            title: "Add Product",
                            description: "Register new inventory items into the system.",
                            color: .green
                        )
                    }


                    Button {
                        path.append(RootManager.viewProduct)
                    } label: {
                        dashboardCard(
                            title: "View Products",
                            description: "Browse, search, and filter the complete product catalog.",
                            color: .purple
                        )
                    }


                    // 📊 Sales Analytics
                    Button {
                        path.append(RootManager.salesAnalytics)
                    } label: {
                        dashboardCard(
                            title: "Sales Analytics",
                            description: "View sales trends and performance reports.",
                            color: .purple
                        )
                    }

                }
                .padding()
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarBackButtonHidden(true)
    }

    // 🔹 CARD COMPONENT
    private func dashboardCard(
        title: String,
        description: String,
        color: Color
    ) -> some View {

        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 12)
                .fill(color)
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: "cube.box")
                        .foregroundColor(.white)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .fontWeight(.semibold)

                Text(description)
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
