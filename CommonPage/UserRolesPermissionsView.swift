import SwiftUI

struct UserRolesPermissionsView: View {

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                roleCard(
                    title: "Admin",
                    permissions: [
                        "All Access",
                        "User Management",
                        "Settings"
                    ]
                )

                roleCard(
                    title: "Manager",
                    permissions: [
                        "View Reports",
                        "Edit Products",
                        "View Users"
                    ]
                )

                roleCard(
                    title: "Staff",
                    permissions: [
                        "View Products",
                        "Add Products",
                        "View Reports"
                    ]
                )

                Spacer()
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("User Roles & Permission")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Role Card
    private func roleCard(title: String, permissions: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {

            Text(title)
                .font(.headline)

            ForEach(permissions, id: \.self) { permission in
                HStack(spacing: 10) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)

                    Text(permission)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(16)
    }
}
