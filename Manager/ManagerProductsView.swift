import SwiftUI

struct ManagerProductsView: View {

    let products: [Product] = [
        Product(name: "Paracetamol 500mg", sku: "MED-001", category: "Pharmacy", quantity: 248, costPrice: 15, sellingPrice: 25),
        Product(name: "Vitamin C Tablets", sku: "MED-002", category: "Pharmacy", quantity: 156, costPrice: 18, sellingPrice: 30),
        Product(name: "Hand Sanitizer 500ml", sku: "HYG-001", category: "Healthcare", quantity: 89, costPrice: 40, sellingPrice: 65)
    ]

    var body: some View {
        VStack(spacing: 0) {

            // ➕ ADD PRODUCT BUTTON (TOP)
            NavigationLink {
                ManagerAddProductView()
            } label: {
                HStack {
                    Image(systemName: "plus.circle.fill")
                    Text("Add Product")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(14)
                .padding()
            }


            // 📦 PRODUCT LIST
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(products) { product in
                        NavigationLink {
                            ManagerProductDetailsView(product: product)
                        } label: {
                            productCard(product)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Products")
        .navigationBarTitleDisplayMode(.inline)
    }

    // 🔹 PRODUCT CARD UI
    private func productCard(_ product: Product) -> some View {
        HStack(spacing: 14) {

            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray5))
                .frame(width: 48, height: 48)
                .overlay(
                    Image(systemName: "cube.box")
                        .foregroundColor(.gray)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)

                Text(product.category)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text("\(product.quantity)")
                    .fontWeight(.bold)
                    .foregroundColor(product.quantity < 50 ? .red : .green)

                Text("In Stock")
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 6)
    }
}
