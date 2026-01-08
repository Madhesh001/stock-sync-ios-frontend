import SwiftUI

struct HelpFAQView: View {

    var body: some View {
        VStack(spacing: 0) {

            List {
                NavigationLink {
                    AddProductHelpView()
                } label: {
                    helpRow(
                        title: "How do I add a new product?",
                        subtitle: "Steps to add products using barcode or manual entry"
                    )
                }

                NavigationLink {
                    ExportReportsHelpView()
                } label: {
                    helpRow(
                        title: "Can I export reports?",
                        subtitle: "Learn how to download sales and stock reports"
                    )
                }

                NavigationLink {
                    AccountAccessHelpView()
                } label: {
                    helpRow(
                        title: "Who can access the app?",
                        subtitle: "Admin, Manager and Staff access explained"
                    )
                }

                NavigationLink {
                    StockAlertsHelpView()
                } label: {
                    helpRow(
                        title: "How do stock alerts work?",
                        subtitle: "Low stock and expiry alert information"
                    )
                }
            }
            .listStyle(.insetGrouped)

            // 📞 Helpline Section
            VStack(spacing: 6) {
                Text("Need more help?")
                    .font(.footnote)
                    .foregroundColor(.secondary)

                Text("📞 Helpline: +91 90000 12345")
                    .font(.footnote)
                    .fontWeight(.semibold)

                Text("support@stocksync.app")
                    .font(.footnote)
                    .foregroundColor(.blue)
            }
            .padding(.vertical, 12)
        }
        .navigationTitle("Help & FAQ")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func helpRow(title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)

            Text(subtitle)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 6)
    }
}
