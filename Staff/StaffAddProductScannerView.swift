import SwiftUI

struct StaffAddProductScannerView: View {

    @State private var scannedSKU: String = ""
    @Binding var path: NavigationPath

    var body: some View {
        ZStack {

            // Dark background (camera simulation)
            Color.black
                .ignoresSafeArea()

            VStack {

                Spacer()

                // 🔲 Scanner Frame
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.blue, lineWidth: 3)
                        .frame(width: 260, height: 180)

                    Rectangle()
                        .fill(Color.red)
                        .frame(width: 220, height: 2)
                }

                Spacer()

                Text("Align barcode to add product")
                    .foregroundColor(.white)
                    .font(.headline)

                Text("Hold your device steady to scan")
                    .foregroundColor(.gray)
                    .font(.caption)
                    .padding(.top, 4)

                Spacer()

                // ✅ Simulate Scan → Navigate to Add Product Form
                Button {
                    scannedSKU = "SKU-98765"   // demo scanned code

                    // 👉 Professional navigation using RootManager
                    path.append(RootManager.addManual)

                } label: {
                    Text("Simulate Scan")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
