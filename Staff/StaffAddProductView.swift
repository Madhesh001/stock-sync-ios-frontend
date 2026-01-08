
import SwiftUI

struct StaffAddProductView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {

            // Scan Product Card
            Button {
                path.append(RootManager.addScan)
            } label: {
                optionCard(
                    icon: "barcode.viewfinder",
                    title: "Scan Product",
                    subtitle: "Use camera to scan barcode"
                )
            }


            // Enter Manually Card
            Button {
                path.append(RootManager.addManual)
            } label: {
                optionCard(
                    icon: "keyboard",
                    title: "Enter Manually",
                    subtitle: "Type product code or SKU"
                )
            }


            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Add Product")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Option Card UI
    private func optionCard(
        icon: String,
        title: String,
        subtitle: String
    ) -> some View {

        HStack(spacing: 16) {

            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 48, height: 48)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(14)

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .fontWeight(.semibold)
                    .foregroundColor(.black)

                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(18)
    }
}
