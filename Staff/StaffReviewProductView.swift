import SwiftUI

struct StaffReviewProductView: View {

    @Environment(\.dismiss) private var dismiss
    @Binding var path: NavigationPath

    let productName: String
    let sku: String
    let price: Double
    let currentStock: Int
    let quantity: Int

    private var remainingStock: Int {
        currentStock - quantity
    }

    private var totalPrice: Double {
        Double(quantity) * price
    }

    var body: some View {
        VStack(spacing: 24) {

            // 🧾 PRODUCT CARD
            VStack(alignment: .leading, spacing: 12) {

                Text(productName)
                    .font(.headline)

                Text("SKU: \(sku)")
                    .font(.caption)
                    .foregroundColor(.gray)

                Divider()

                infoRow(
                    title: "Price",
                    value: "₹ \(String(format: "%.2f", price))"
                )

                infoRow(title: "Current Stock", value: "\(currentStock)")
                infoRow(title: "Quantity to Sell", value: "\(quantity)")

                infoRow(
                    title: "Remaining Stock",
                    value: "\(remainingStock)",
                    highlight: remainingStock < 3
                )

                Divider()

                infoRow(
                    title: "Total Amount",
                    value: "₹ \(String(format: "%.2f", totalPrice))",
                    bold: true
                )
            }
            .padding()
            .background(Color.white)
            .cornerRadius(18)

            // ✅ CONFIRM SALE
            NavigationLink {
                StaffSaleCompletedView(
                    productName: productName,
                    quantity: quantity,
                    remainingStock: remainingStock,
                    path:$path
                )
            } label: {
                Text("Confirm Sale")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Review Product")
        .navigationBarTitleDisplayMode(.inline)

        // ✅ FORCE IOS BACK BUTTON (GUARANTEED)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.blue)
                }
            }
        }
    }

    // MARK: - Info Row
    private func infoRow(
        title: String,
        value: String,
        bold: Bool = false,
        highlight: Bool = false
    ) -> some View {

        HStack {
            Text(title)
                .foregroundColor(.gray)

            Spacer()

            Text(value)
                .fontWeight(bold ? .semibold : .regular)
                .foregroundColor(highlight ? .red : .black)
        }
    }
}
