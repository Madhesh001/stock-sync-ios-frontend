import SwiftUI

struct StockAlertsHelpView: View {

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text("Stock & Expiry Alerts")
                    .font(.headline)

                Text("""
The app automatically notifies you when:

• Stock goes below minimum level
• Products are nearing expiry
• Out-of-stock items occur

Alerts help you restock on time and avoid losses.
""")
            }
            .padding()
        }
        .navigationTitle("Stock Alerts")
        .navigationBarTitleDisplayMode(.inline)
    }
}
