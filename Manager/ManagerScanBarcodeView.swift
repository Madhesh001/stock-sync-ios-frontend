import SwiftUI

struct ManagerScanBarcodeView: View {

    @State private var quantity: Int = 1
    @State private var goToReview = false
    @State private var goToManual = false

    var body: some View {
        ZStack {

            Color.black
                .ignoresSafeArea()

            VStack(spacing: 24) {

                Spacer().frame(height: 20)

                // 🔲 Scanner Frame
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white, lineWidth: 2)
                        .frame(width: 280, height: 200)

                    Rectangle()
                        .fill(Color.blue)
                        .frame(height: 2)
                }

                Text("Align barcode inside the frame")
                    .foregroundColor(.white)
                    .font(.subheadline)

                // 🔢 Quantity Input
                VStack(alignment: .leading, spacing: 8) {
                    Text("Quantity to Add")
                        .foregroundColor(.white)
                        .font(.caption)

                    Stepper(value: $quantity, in: 1...100) {
                        Text("\(quantity)")
                            .foregroundColor(.white)
                            .fontWeight(.semibold)
                    }
                    .padding()
                    .background(Color.white.opacity(0.15))
                    .cornerRadius(12)
                }
                .padding(.horizontal)

                Spacer()

                // 🔵 Scan Button
                Button {
                    goToReview = true
                } label: {
                    Text("Scan")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
                .padding(.horizontal)

                // ⌨️ Manual Entry
                Button {
                    goToManual = true
                } label: {
                    Text("Enter code manually")
                        .foregroundColor(.white)
                        .font(.footnote)
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Scan Barcode")
        .navigationBarTitleDisplayMode(.inline)

        // Navigation
        .navigationDestination(isPresented: $goToReview) {
            ManagerReviewProductView()
            // quantity is ready to pass later if needed
        }

        .navigationDestination(isPresented: $goToManual) {
            ManagerAddProductView()
        }
    }
}
