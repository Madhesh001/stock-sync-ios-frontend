import SwiftUI

struct AdminEditProductView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var name = "Paracetamol 500mg"
    @State private var sku = "MED-001"
    @State private var category = "Pharmacy"
    @State private var cost = "15.00"
    @State private var price = "25.00"

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                TextField("Product Name", text: $name)
                    .textFieldStyle(.roundedBorder)

                TextField("SKU / Barcode", text: $sku)
                    .textFieldStyle(.roundedBorder)

                TextField("Category", text: $category)
                    .textFieldStyle(.roundedBorder)

                HStack {
                    TextField("Cost Price", text: $cost)
                        .textFieldStyle(.roundedBorder)
                    TextField("Selling Price", text: $price)
                        .textFieldStyle(.roundedBorder)
                }

                Button("Save Changes") {
                    dismiss()
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(14)
            }
            .padding()
        }
        .navigationTitle("Edit Product")
        .navigationBarTitleDisplayMode(.inline)
    }
}
