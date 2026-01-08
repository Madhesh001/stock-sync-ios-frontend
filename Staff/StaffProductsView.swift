import SwiftUI

struct StaffProductsView: View {

    @State private var searchText = ""
    @Binding var path: NavigationPath

    // Demo product list
    let products = [
        Product(
            name: "Paracetamol 500mg",
            sku: "MED-001",
            category: "Pharmacy",
            quantity: 248,
            costPrice: 15.00,
            sellingPrice: 25.00
        ),
        Product(
            name: "Vitamin C Tablets",
            sku: "MED-002",
            category: "Pharmacy",
            quantity: 156,
            costPrice: 40.00,
            sellingPrice: 60.00
        ),
        Product(
            name: "Hand Sanitizer 500ml",
            sku: "HYG-001",
            category: "Healthcare",
            quantity: 89,
            costPrice: 70.00,
            sellingPrice: 99.00
        ),
        Product(
            name: "Face Masks (Box)",
            sku: "HYG-002",
            category: "Healthcare",
            quantity: 45,
            costPrice: 120.00,
            sellingPrice: 180.00
        )
    ]

    var body: some View {
        VStack(spacing: 16) {

            // 🔍 Search
            TextField("Search products...", text: $searchText)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)

            // ➕ Add Product (FIXED navigation)
            Button {
                path.append(RootManager.addProduct)
            } label: {
                HStack {
                    Image(systemName: "plus")
                    Text("Add Product")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(14)
                .padding(.horizontal)
            }

            // 📦 Product List
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(products) { product in
                        NavigationLink {
                            StaffProductDetailView(product: product)
                        } label: {
                            productRow(product)
                        }
                    }
                }
                .padding(.horizontal)
            }

            Spacer()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Products")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Product Row UI
    private func productRow(_ product: Product) -> some View {
        HStack(spacing: 12) {

            Image(systemName: "cube.box")
                .frame(width: 40, height: 40)
                .background(Color(.systemGray5))
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .fontWeight(.semibold)

                Text("\(product.sku) • \(product.category)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Text("Qty: \(product.quantity)")
                .font(.caption)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.blue.opacity(0.1))
                .foregroundColor(.blue)
                .cornerRadius(20)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
    }
}
