import SwiftUI

struct StaffBarcodeScannerView: View {

    @State private var quantity = "1"
    @State private var showAlert = false
    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            Color.black
                .ignoresSafeArea()

            VStack {

                Spacer()

                // 🔲 Scanner Frame (UI only)
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.blue, lineWidth: 3)
                        .frame(width: 260, height: 180)

                    Rectangle()
                        .fill(Color.red)
                        .frame(width: 220, height: 2)
                }

                Spacer()

                Text("Align barcode to sell product")
                    .foregroundColor(.white)
                    .font(.headline)

                Text("Enter quantity after scanning")
                    .foregroundColor(.gray)
                    .font(.caption)
                    .padding(.top, 4)

                // 🔢 Quantity Input
                VStack(alignment: .leading, spacing: 6) {
                    Text("Quantity")
                        .foregroundColor(.white)
                        .font(.caption)

                    TextField("1", text: $quantity)
                        .keyboardType(.numberPad)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.top, 12)

                Spacer()

                // ✅ Proceed to Review
                Button {
                    handleScan()
                } label: {
                    Text("Proceed to Review")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
                .padding(.horizontal)
                .padding(.bottom, 10)
                .alert("Invalid Quantity", isPresented: $showAlert) {
                    Button("OK", role: .cancel) { }
                } message: {
                    Text("Please enter a valid quantity.")
                }

                // ✅ Enter manually
                NavigationLink {
                    StaffEnterProductCodeView(path: $path)
                } label: {
                    Text("Enter code manually")
                        .foregroundColor(.white)
                        .font(.caption)
                        .padding(.bottom, 20)
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Handle Scan
    private func handleScan() {
        guard let qty = Int(quantity), qty > 0 else {
            showAlert = true
            return
        }

        path.append(
            RootManager.sellReview(
                productName: "Premium Leather Backpack",
                sku: "6526",
                price: 129.50,
                currentStock: 8,
                quantity: qty
            )
        )


    }
}
