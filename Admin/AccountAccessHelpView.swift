import SwiftUI

struct AccountAccessHelpView: View {

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text("User Roles & Access")
                    .font(.headline)

                Text("""
The app supports three roles:

Admin:
• Full access
• Add users
• View all analytics

Manager:
• Manage products
• View reports

Staff:
• Add and update products
• Limited access
""")
            }
            .padding()
        }
        .navigationTitle("User Access")
        .navigationBarTitleDisplayMode(.inline)
    }
}
