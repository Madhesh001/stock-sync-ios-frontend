import SwiftUI

struct AddProductHelpView: View {

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text("Adding a New Product")
                    .font(.headline)

                Text("""
You can add products in two ways:

1. Barcode Scan:
• Open Products tab
• Tap Scan Product
• Scan the barcode
• Review details and confirm

2. Manual Entry:
• Open Products tab
• Tap Add Product
• Enter product name, category, price and stock
• Save the product
""")

                Text("""
Tips:
• Always verify expiry date
• Select correct category
• Keep stock updated regularly
""")
                .font(.footnote)
                .foregroundColor(.secondary)
            }
            .padding()
        }
        .navigationTitle("Add Product Help")
        .navigationBarTitleDisplayMode(.inline)
    }
}
