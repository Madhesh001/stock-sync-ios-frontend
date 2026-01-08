import SwiftUI

struct StaffAddProductFormView: View {

    // ✅ This parameter is REQUIRED (fixes the error)
    let skuFromScan: String?

    @State private var productName = ""
    @State private var sku = ""
    @State private var category = ""
    @State private var price = ""
    @State private var stock = ""
    @Binding var path: NavigationPath

    @State private var showAlert = false
    @State private var goToSuccess = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                formField(
                    title: "Product Name",
                    placeholder: "Enter product name",
                    text: $productName
                )

                formField(
                    title: "Product Code / SKU",
                    placeholder: "Enter SKU",
                    text: $sku
                )

                formField(
                    title: "Category",
                    placeholder: "e.g. Grocery, Pharma",
                    text: $category
                )

                formField(
                    title: "Price",
                    placeholder: "Enter price",
                    text: $price,
                    keyboard: .decimalPad
                )

                formField(
                    title: "Initial Stock",
                    placeholder: "Enter quantity",
                    text: $stock,
                    keyboard: .numberPad
                )

                Button {
                    handleSave()
                } label: {
                    Text("Save Product")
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
        .navigationTitle("Add Product")
        .navigationBarTitleDisplayMode(.inline)

        // ✅ Auto-fill SKU if coming from scanner
        .onAppear {
            if let scannedSKU = skuFromScan {
                sku = scannedSKU
            }
        }

        .alert("Missing Information", isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Please fill all required fields.")
        }

        .navigationDestination(isPresented: $goToSuccess) {
            StaffProductAddedSuccessView(path:$path)
        }
    }

    // MARK: - Save Validation
    private func handleSave() {
        if productName.isEmpty ||
            sku.isEmpty ||
            category.isEmpty ||
            price.isEmpty ||
            stock.isEmpty {

            showAlert = true
            return
        }

        goToSuccess = true
    }

    // MARK: - Reusable Field
    private func formField(
        title: String,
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
                .background(Color(.systemGray6))
                .cornerRadius(12)
        }
    }
}
