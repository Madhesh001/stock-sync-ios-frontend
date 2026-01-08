import SwiftUI

struct AdminScanProductView: View {

    @Binding var path: NavigationPath

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 24) {

                Spacer()

                // 🔳 SCAN FRAME
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.white, lineWidth: 2)
                        .frame(height: 260)

                    Rectangle()
                        .fill(Color.blue)
                        .frame(height: 2)
                }

                Text("Align barcode inside the frame")
                    .foregroundColor(.white.opacity(0.7))
                    .font(.caption)

                // 🔵 SCAN BUTTON
                Button {
                    path.append(RootManager.adminReviewProduct)
                } label: {
                    Text("Scan")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(16)
                }
                .padding(.horizontal)

                // Manual Entry
                Button {
                    path.append(RootManager.adminAddProduct)
                } label: {
                    Text("Enter code manually")
                        .foregroundColor(.white.opacity(0.8))
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Scan Barcode")
        .navigationBarTitleDisplayMode(.inline)
    }
}
