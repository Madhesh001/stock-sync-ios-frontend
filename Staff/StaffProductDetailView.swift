import SwiftUI

struct StaffProductDetailView: View {

    let product: Product

    @Environment(\.dismiss) private var dismiss

    // Edit mode
    @State private var isEditing = false
    @State private var showDeleteAlert = false

    // Editable fields (local only)
    @State private var name = ""
    @State private var category = ""
    @State private var quantity = ""

    var body: some View {
        VStack(spacing: 20) {

            editableField("Product Name", text: $name)
            editableField("SKU / Barcode", text: .constant(product.sku), editable: false)
            editableField("Category", text: $category)
            editableField("Available Quantity", text: $quantity, keyboard: .numberPad)

            Spacer()

            // Delete Button
            Button {
                showDeleteAlert = true
            } label: {
                Text("Delete Product")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundColor(.red)
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(14)
            }
            .padding(.bottom)
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)

        // Edit button (top-right)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(isEditing ? "Done" : "Edit") {
                    isEditing.toggle()
                }
            }
        }

        // Delete confirmation
        .alert("Delete Product?", isPresented: $showDeleteAlert) {
            Button("Delete", role: .destructive) {
                dismiss()
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Are you sure you want to delete this product? This action cannot be undone.")
        }

        // Load initial data
        .onAppear {
            name = product.name
            category = product.category
            quantity = "\(product.quantity)"
        }
    }

    // MARK: - Editable / Read-only Field
    private func editableField(
        _ title: String,
        text: Binding<String>,
        editable: Bool = true,
        keyboard: UIKeyboardType = .default
    ) -> some View {

        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            if isEditing && editable {
                TextField("", text: text)
                    .keyboardType(keyboard)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
            } else {
                Text(text.wrappedValue)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
            }
        }
    }
}
