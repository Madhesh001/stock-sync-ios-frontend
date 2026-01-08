import SwiftUI

struct ManagerReviewProductView: View {

    @State private var productName = "Aspirin 100mg"
    @State private var category = "Pharmacy"
    @State private var costPrice = "8.00"
    @State private var sellingPrice = "15.00"

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // Info banner
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    Text("Product information auto-filled from barcode")
                        .font(.footnote)
                        .foregroundColor(.green)
                }
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(12)

                field("Product Name", text: $productName)

                field("Category", text: $category)

                HStack(spacing: 12) {
                    field("Cost Price", text: $costPrice)
                    field("Selling Price", text: $sellingPrice)
                }

                Button {
                    // Save logic later
                } label: {
                    Text("Confirm & Save")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
                .padding(.top, 10)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Review Product Info")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func field(_ title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            TextField("", text: text)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
        }
    }
}
