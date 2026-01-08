import SwiftUI

struct AdminReviewProductView: View {

    @Binding var path: NavigationPath

    // Auto-filled values (from barcode)
    @State private var productName = "Aspirin 100mg"
    @State private var category = "Pharmacy"
    @State private var costPrice = "8.00"
    @State private var sellingPrice = "15.00"

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // ✅ AUTO-FILLED INFO BANNER
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)

                    Text("Product information auto-filled from barcode")
                        .font(.caption)
                        .foregroundColor(.green)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color.green.opacity(0.12))
                .cornerRadius(12)

                // PRODUCT NAME
                inputField(
                    title: "Product Name",
                    text: $productName
                )

                // CATEGORY
                VStack(alignment: .leading, spacing: 6) {
                    Text("Category")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Picker("Category", selection: $category) {
                        Text("Pharmacy").tag("Pharmacy")
                        Text("Grocery").tag("Grocery")
                        Text("Electronics").tag("Electronics")
                    }
                    .pickerStyle(.menu)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                }

                // COST & SELLING PRICE
                HStack(spacing: 12) {
                    inputField(
                        title: "Cost Price",
                        text: $costPrice
                    )

                    inputField(
                        title: "Selling Price",
                        text: $sellingPrice
                    )
                }

                // CONFIRM BUTTON
                Button {
                    // Save → go back to products
                    path.append(RootManager.adminProducts)
                } label: {
                    Text("Confirm & Save")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(16)
                }
                .padding(.top, 10)

                Spacer(minLength: 20)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Review Product Info")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Input Field Helper
    private func inputField(
        title: String,
        text: Binding<String>
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)

            TextField("", text: text)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
        }
    }
}
