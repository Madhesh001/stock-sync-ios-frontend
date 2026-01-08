import SwiftUI

struct ManagerProductDetailsView: View {

    let product: Product
    @State private var showDeleteConfirm = false

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(spacing: 18) {

                    // 🖼 PRODUCT IMAGE
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color(.systemGray6))
                        .frame(height: 180)
                        .overlay(
                            Image(systemName: "cube.box")
                                .font(.system(size: 50))
                                .foregroundColor(.gray)
                        )

                    // 📝 NAME & CATEGORY
                    VStack(alignment: .leading, spacing: 6) {
                        Text(product.name)
                            .font(.title3)
                            .fontWeight(.bold)

                        Text("\(product.sku) • \(product.category)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    // 📊 PRODUCT DETAILS CARD
                    VStack(spacing: 12) {
                        infoRow("Cost Price", "₹\(String(format: "%.2f", product.costPrice))")
                        infoRow("Selling Price", "₹\(String(format: "%.2f", product.sellingPrice))")
                        infoRow("Available Stock", "\(product.quantity)", highlight: true)
                        infoRow("Reorder Level", "50")
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)

                    // ✏️ EDIT PRODUCT (UNCHANGED CONNECTION)
                    NavigationLink {
                        ManagerEditProductView(product: product)
                    } label: {
                        Label("Edit Product", systemImage: "pencil")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(14)
                    }
                }
                .padding()
            }

            // 🔴 DELETE SECTION (PROPERLY ARRANGED)
            VStack(spacing: 8) {
                Button {
                    showDeleteConfirm = true
                } label: {
                    Text("Delete Product")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.15))
                        .foregroundColor(.red)
                        .cornerRadius(14)
                }

                Text("This action cannot be undone.")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog(
            "Are you sure you want to delete this product?",
            isPresented: $showDeleteConfirm,
            titleVisibility: .visible
        ) {
            Button("Delete Product", role: .destructive) {
                // 🔥 delete logic later
            }
            Button("Cancel", role: .cancel) { }
        }
    }

    // 🔹 Info Row
    private func infoRow(
        _ title: String,
        _ value: String,
        highlight: Bool = false
    ) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .fontWeight(highlight ? .bold : .regular)
                .foregroundColor(highlight ? .blue : .primary)
        }
    }
}
