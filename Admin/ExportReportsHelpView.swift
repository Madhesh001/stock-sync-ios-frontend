import SwiftUI

struct ExportReportsHelpView: View {

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text("Exporting Reports")
                    .font(.headline)

                Text("""
You can export reports for:

• Sales summary
• Stock availability
• Low stock products
• Expiry-based products

Steps:
1. Open Analytics
2. Select report type
3. Choose date range
4. Tap Export
""")

                Text("""
Reports can be downloaded as files and shared with accountants or managers.
""")
                .font(.footnote)
                .foregroundColor(.secondary)
            }
            .padding()
        }
        .navigationTitle("Export Reports")
        .navigationBarTitleDisplayMode(.inline)
    }
}
