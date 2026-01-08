import SwiftUI

struct ManagerHelpFAQView: View {

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {

                helpLink(
                    title: "How do I add a new product?",
                    subtitle: "Steps to add products to inventory.",
                    detail: "Managers can add new products using barcode scanning or manual entry. Go to the dashboard, tap Scan Product, scan the barcode, review details, and save. You can also choose Enter Code Manually to add products without a barcode."
                )

                helpLink(
                    title: "How do I update stock quantity?",
                    subtitle: "Change available stock levels.",
                    detail: "Open View Products from the dashboard, select the product, update the stock quantity, and save changes. Stock updates are reflected instantly."
                )

                helpLink(
                    title: "How do I scan products?",
                    subtitle: "Using barcode scanner.",
                    detail: "Tap Scan Product on the dashboard and use the device camera to scan the barcode. The product details will appear automatically for review."
                )

                helpLink(
                    title: "Can I add products manually?",
                    subtitle: "Adding products without barcode.",
                    detail: "If a product does not have a barcode, choose Enter Code Manually on the scan screen and fill in the product details."
                )

                helpLink(
                    title: "Who can manage products?",
                    subtitle: "Manager vs staff permissions.",
                    detail: "Only Managers have permission to add, edit, or update products. Staff members can view products but cannot modify inventory."
                )

            }
            .padding(.horizontal)   // ✅ proper side spacing
            .padding(.top, 12)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Help & FAQ")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Reusable aligned link
    private func helpLink(
        title: String,
        subtitle: String,
        detail: String
    ) -> some View {

        NavigationLink {
            ManagerHelpDetailView(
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
