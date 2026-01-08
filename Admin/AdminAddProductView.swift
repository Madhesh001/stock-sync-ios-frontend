import SwiftUI

struct AdminAddProductView: View {

    @Binding var path: NavigationPath

    @State private var productName = ""
    @State private var sku = ""
    @State private var category = ""
    @State private var costPrice = ""
    @State private var sellingPrice = ""
    @State private var openingStock = ""
    @State private var reorderLevel = ""
    @State private var expiryDate = Date()

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                inputField("Product Name", "Enter product name", text: $productName)
                inputField("SKU / Barcode", "Enter SKU or barcode", text: $sku)

                // Category
                VStack(alignment: .leading, spacing: 6) {
                    Text("Category")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Picker("Select category", selection: $category) {
                        Text("Select category").tag("")
                        Text("Grocery").tag("Grocery")
                        Text("Pharmacy").tag("Pharmacy")
                        Text("Electronics").tag("Electronics")
                    }
                    .pickerStyle(.menu)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                }

                HStack(spacing: 12) {
                    inputField("Cost Price", "0.00", text: $costPrice)
                    inputField("Selling Price", "0.00", text: $sellingPrice)
                }

                HStack(spacing: 12) {
                    inputField("Opening Stock", "0", text: $openingStock)
                    inputField("Reorder Level", "0", text: $reorderLevel)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Expiry Date (Optional)")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    DatePicker(
                        "Select date",
                        selection: $expiryDate,
                        displayedComponents: .date
                    )
                    .datePickerStyle(.compact)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                }

                // Save Button
                Button {
                    path.append(RootManager.adminProducts)
                } label: {
                    Text("Save Product")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(16)
                }
                .padding(.top, 10)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Add Product")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Input Field Helper (✅ THIS FIXES THE ERROR)
    private func inputField(
        _ title: String,
        _ placeholder: String,
        text: Binding<String>
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)

            TextField(placeholder, text: text)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
        }
    }
}
