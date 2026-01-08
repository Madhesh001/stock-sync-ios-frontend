import SwiftUI

struct CategoryProductsView: View {

    let title: String
    let products: [CategoryProduct]
    @State private var searchText = ""

    var body: some View {
        VStack(spacing: 12) {

            // 🔍 Search Bar
            TextField("Search products", text: $searchText)
                .padding(12)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)

            ScrollView {
                VStack(spacing: 14) {
                    ForEach(filteredProducts) { product in
                        productRow(product)
                    }
                }
                .padding()
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var filteredProducts: [CategoryProduct] {
        searchText.isEmpty
        ? products
        : products.filter { $0.name.lowercased().contains(searchText.lowercased()) }
    }

    private func productRow(_ product: CategoryProduct) -> some View {
        HStack(spacing: 14) {

            Image(product.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 56, height: 56)
                .cornerRadius(10)
                .clipped()

            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .fontWeight(.semibold)

                Text("Qty: \(product.quantity)")
                    .font(.caption)
                    .foregroundColor(.gray)

                Text(product.price)
                    .fontWeight(.bold)
            }

            Spacer()

            Image(systemName: "ellipsis")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 6)
    }
}
