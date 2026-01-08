import SwiftUI

struct AdminProductsView: View {

    @Binding var path: NavigationPath   // ✅ FIXED
    @State private var searchText = ""

    var body: some View {
        VStack(spacing: 16) {

            // 🔍 Search bar (existing UI)
            TextField("Search products...", text: $searchText)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

            // ➕ Add Product button
            Button {
                path.append(RootManager.adminAddProduct)
            } label: {
                Label("Add Product", systemImage: "plus")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }

            // 📦 Products list
            ScrollView {
                VStack(spacing: 12) {

                    // Example product row (existing UI pattern)
                    Button {
                        path.append(RootManager.adminProductDetails)
                    } label: {
                        ProductRow(
                            name: "Paracetamol 500mg",
                            code: "MED-001",
                            category: "Pharmacy",
                            qty: 248
                        )
                    }
                    Button {
                        path.append(RootManager.adminProductDetails)
                    } label: {
                        ProductRow(
                            name: "ASPIRIN 500mg",
                            code: "MED-001",
                            category: "Pharmacy",
                            qty: 145
                        )
                    }
                    Button {
                        path.append(RootManager.adminProductDetails)
                    } label: {
                        ProductRow(
                            name: "DOLO 650 500mg",
                            code: "MED-001",
                            category: "Pharmacy",
                            qty: 180
                        )
                    }

                    .buttonStyle(.plain)
                }
            }
        }
        .padding()
        .navigationTitle("Products")
        .navigationBarTitleDisplayMode(.inline)
    }
}
