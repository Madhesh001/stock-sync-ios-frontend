import SwiftUI

struct StaffHelpFAQView: View {

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {

                helpLink(
                    title: "How do I sell a product?",
                    subtitle: "Steps to complete a sale.",
                    detail: "To sell a product, open the Staff Dashboard and tap Sell Product. Scan the product barcode, verify product details, enter quantity, and confirm the sale."
                )

                helpLink(
                    title: "How do I scan products?",
                    subtitle: "Using the barcode scanner.",
                    detail: "Tap Sell Product or Scan Product from the dashboard. Use the device camera to scan the barcode. Ensure good lighting for best results."
                )

                helpLink(
                    title: "Can staff add new products?",
                    subtitle: "Product access for staff.",
                    detail: "Staff members cannot add new products manually. Only Managers can add or edit product details."
                )

                helpLink(
                    title: "What if a barcode does not scan?",
                    subtitle: "Handling scan issues.",
                    detail: "If the barcode does not scan, inform the Manager. Staff should not add products manually."
                )

                helpLink(
                    title: "How do I change my password?",
                    subtitle: "Update your login password.",
                    detail: "Go to Profile → Change Password. Enter your current password, set a new password, and save changes."
                )

            }
            .padding(.horizontal)
            .padding(.top, 12)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Help & FAQ")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Help Card + Navigation
    private func helpLink(
        title: String,
        subtitle: String,
        detail: String
    ) -> some View {

        NavigationLink {
            StaffHelpDetailView(
                title: title,
                description: detail
            )
        } label: {
            VStack(alignment: .leading, spacing: 6) {

                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(14)
        }
    }
}
