import SwiftUI

struct ManagerAddProductView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var productName = ""
    @State private var sku = ""
    @State private var selectedCategory = ""
    @State private var costPrice = ""
    @State private var sellingPrice = ""
    @State private var openingStock = ""
    @State private var reorderLevel = ""
    @State private var expiryDate = Date()

    let categories = ["Pharmacy", "Healthcare", "Groceries", "Electronics", "Stationery", "Hardware"]

    var body: some View {
        VStack {

            ScrollView {
                VStack(spacing: 16) {

                    inputField("Product Name", placeholder: "Enter product name", text: $productName)

                    inputField("SKU / Barcode", placeholder: "Enter SKU or barcode", text: $sku)

                    // Category Picker
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Category")
                            .font(.caption)
                            .foregroundColor(.gray)

                        Menu {
                            ForEach(categories, id: \.self) { category in
                                Button(category) {
                                    selectedCategory = category
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedCategory.isEmpty ? "Select category" : selectedCategory)
                                    .foregroundColor(selectedCategory.isEmpty ? .gray : .primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                        }
                    }

                    // Cost & Selling Price
                    HStack(spacing: 12) {
                        inputField("Cost Price", placeholder: "0.00", text: $costPrice, keyboard: .decimalPad)
                        inputField("Selling Price", placeholder: "0.00", text: $sellingPrice, keyboard: .decimalPad)
                    }

                    // Opening & Reorder
                    HStack(spacing: 12) {
                        inputField("Opening Stock", placeholder: "0", text: $openingStock, keyboard: .numberPad)
                        inputField("Reorder Level", placeholder: "0", text: $reorderLevel, keyboard: .numberPad)
                    }

                    // Expiry Date
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Expiry Date (Optional)")
                            .font(.caption)
                            .foregroundColor(.gray)

                        DatePicker(
                            "",
                            selection: $expiryDate,
                            displayedComponents: .date
                        )
                        .datePickerStyle(.compact)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                    }
                }
                .padding()
            }

            // 💾 SAVE PRODUCT BUTTON
            Button {
                dismiss()
            } label: {
                Text("Save Product")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Add Product")
        .navigationBarTitleDisplayMode(.inline)
    }

    // 🔹 Reusable Input Field
    private func inputField(
        _ title: String,
        placeholder: String,
        text: Binding<String>,
        keyboard: UIKeyboardType = .default
    ) -> some View {

        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            TextField(placeholder, text: text)
                .keyboardType(keyboard)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
        }
    }
}
