import SwiftUI

struct StaffEnterProductCodeView: View {

    @State private var productCode = ""
    @State private var quantity = "1"
    @State private var showAlert = false
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 24) {

            TextField("Product Code", text: $productCode)
                .textFieldStyle(.roundedBorder)

            TextField("Quantity", text: $quantity)
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)

            Button("Fetch Product") {
                handleFetch()
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationTitle("Enter Product Code")
    }

    private func handleFetch() {
        guard !productCode.isEmpty,
              let qty = Int(quantity), qty > 0 else {
            showAlert = true
            return
        }

        path.append(
            RootManager.sellReview(
                productName: "Premium Leather Backpack",
                sku: productCode,
                price: 129.50,
                currentStock: 8,
                quantity: qty
            )
        )
    }
}
