import SwiftUI

struct AdminLowStockView: View {
    @State private var showAdjustStock = false

    let items = [
        ("Vitamin D Capsules", "Pharmacy", 8, 20),
        ("Hand Soap", "Healthcare", 12, 30),
        ("Cotton Swabs", "Healthcare", 15, 50)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                ForEach(items, id: \.0) { item in
                    VStack(alignment: .leading, spacing: 12) {

                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.orange)

                            VStack(alignment: .leading) {
                                Text(item.0)
                                    .fontWeight(.semibold)
                                Text(item.1)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }

                            Spacer()

                            Text("\(item.2)")
                                .foregroundColor(.orange)
                                .fontWeight(.bold)
                            Text("of \(item.3)")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }

                        // ✅ FIXED BUTTON
                        Button {
                            showAdjustStock = true
                        } label: {
                            Text("Adjust Stock")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 6)
                }
            }
            .padding()
        }
        .navigationTitle("Low Stock")
        .sheet(isPresented: $showAdjustStock) {
            AdjustStockView(currentQuantity: 15)
                .presentationDetents([.fraction(0.55)])
                .presentationDragIndicator(.hidden)
        }
    }
}
