import SwiftUI

struct AdminProductDetailsView: View {

    @State private var showDeleteAlert = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemGray5))
                    .frame(height: 180)
                    .overlay(
                        Image(systemName: "cube.box")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                    )

                VStack(alignment: .leading, spacing: 6) {
                    Text("Paracetamol 500mg")
                        .font(.title3)
                        .fontWeight(.semibold)

                    Text("MED-001 • Pharmacy")
                        .font(.caption)
                        .foregroundColor(.gray)
                }

                VStack(spacing: 12) {
                    infoRow("Cost Price", "₹15.00")
                    infoRow("Selling Price", "₹25.00")
                    infoRow("Current Stock", "248 units")
                    infoRow("Reorder Level", "50 units")
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)

                Button {
                    NotificationCenter.default.post(
                        name: .goToEditProductPage,
                        object: nil
                    )
                } label: {
                    Label("Edit Product", systemImage: "pencil")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }

                Button {
                    showDeleteAlert = true
                } label: {
                    Label("Delete Product", systemImage: "trash")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.1))
                        .foregroundColor(.red)
                        .cornerRadius(14)
                }
            }
            .padding()
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Delete Product?", isPresented: $showDeleteAlert) {
            Button("Delete", role: .destructive) {
                // later: remove product from list
            }
            Button("Cancel", role: .cancel) { }
        }
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundColor(.gray)
            Spacer()
            Text(value).fontWeight(.semibold)
        }
    }
}
