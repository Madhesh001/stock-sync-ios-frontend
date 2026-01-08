import SwiftUI

struct StaffSellProductView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {

            // Scan Product Card
            Button {
                path.append(RootManager.sellScan)
            } label: {
                optionCard(
                    icon: "barcode.viewfinder",
                    title: "Scan Product",
                    subtitle: "Use camera to scan barcode"
                )
            }


            Button {
                path.append(RootManager.sellManual)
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
        .navigationTitle("Sell Product")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Option Card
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
