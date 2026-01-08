import SwiftUI

struct ManagerEditProductView: View {

    let product: Product
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var cost = ""
    @State private var selling = ""

    var body: some View {
        VStack {

            Form {
                Section(header: Text("PRODUCT INFORMATION")) {
                    TextField("Product Name", text: $name)
                    Text(product.sku)
                        .foregroundColor(.gray)
                }

                Section(header: Text("PRICING DETAILS")) {
                    TextField("Cost Price", text: $cost)
                        .keyboardType(.decimalPad)

                    TextField("Selling Price", text: $selling)
                        .keyboardType(.decimalPad)
                }
            }

            // 💾 SAVE BUTTON (BOTTOM – LIKE IMAGE)
            Button {
                dismiss()
            } label: {
                Text("Save Changes")
                    .fontWeight(.semibold)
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
        .onAppear {
            name = product.name
            cost = "\(product.costPrice)"
            selling = "\(product.sellingPrice)"
        }
    }
}
