import SwiftUI

struct NotificationsView: View {
    @Environment(\.dismiss) private var dismiss


    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                
              


                notificationCard(
                    icon: "bell.fill",
                    iconColor: .orange,
                    title: "Low Stock Alert",
                    message: "Vitamin D Capsules running low",
                    time: "5 mins ago"
                )

                notificationCard(
                    icon: "cart.fill",
                    iconColor: .green,
                    title: "New Sale",
                    message: "Order #1234 completed",
                    time: "1 hour ago"
                )

                notificationCard(
                    icon: "exclamationmark.triangle.fill",
                    iconColor: .red,
                    title: "Expiry Alert",
                    message: "3 products expiring soon",
                    time: "2 hours ago"
                )

                Spacer(minLength: 20)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                }
            }
        }
    }

    // MARK: - Notification Card
    private func notificationCard(
        icon: String,
        iconColor: Color,
        title: String,
        message: String,
        time: String
    ) -> some View {

        HStack(spacing: 14) {

            ZStack {
                Circle()
                    .fill(iconColor.opacity(0.15))
                    .frame(width: 44, height: 44)

                Image(systemName: icon)
                    .foregroundColor(iconColor)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .fontWeight(.semibold)

                Text(message)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text(time)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.04), radius: 6)
    }
}
