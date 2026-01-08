import SwiftUI

struct TermsConditionsView: View {

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // 🔹 Main Card
                VStack(alignment: .leading, spacing: 20) {

                    section(
                        title: "1. Acceptance of Terms",
                        content:
                        "By accessing and using the StockSync application, you agree to be bound by these Terms & Conditions, all applicable laws, and regulations. If you do not agree with any part of these terms, you must not use this application."
                    )

                    section(
                        title: "2. Use License",
                        content:
                        "Permission is granted to temporarily download and use StockSync for personal and business inventory management purposes only. This license does not include permission to modify, distribute, or reverse engineer the application."
                    )

                    section(
                        title: "3. Account Responsibilities",
                        content:
                        "You are responsible for maintaining the confidentiality of your account credentials. Any activity that occurs under your account is your responsibility. StockSync is not liable for any loss resulting from unauthorized account access."
                    )

                    section(
                        title: "4. Disclaimer",
                        content:
                        "The materials and services provided by StockSync are offered on an \"as is\" basis. StockSync makes no warranties, expressed or implied, and hereby disclaims all other warranties including, without limitation, implied warranties of merchantability and fitness for a particular purpose."
                    )

                    section(
                        title: "5. Limitations of Liability",
                        content:
                        "In no event shall StockSync or its suppliers be liable for any damages (including, without limitation, loss of data or profit, or business interruption) arising out of the use or inability to use the application."
                    )

                    section(
                        title: "6. Data & Privacy Policy",
                        content:
                        "Your use of StockSync is also governed by our Privacy Policy. We ensure that your business and personal data is handled securely and is not shared with third parties without consent, except as required by law."
                    )

                    section(
                        title: "7. Modifications to Terms",
                        content:
                        "StockSync may revise these Terms & Conditions at any time without notice. By continuing to use the app, you agree to be bound by the current version of the terms."
                    )

                    section(
                        title: "8. Governing Law",
                        content:
                        "These terms shall be governed and interpreted in accordance with the laws of India, without regard to its conflict of law provisions."
                    )
                }
                .padding()
                .background(Color.white)
                .cornerRadius(18)
                .shadow(radius: 4)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Terms & Conditions")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Section Builder
    private func section(title: String, content: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)

            Text(content)
                .font(.footnote)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.leading)
        }
    }
}
