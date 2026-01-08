import SwiftUI

struct AdminUsersListView: View {

    @Binding var path: NavigationPath

    // Demo users (replace later with API)
    let users: [UserModel] = [
        UserModel(
            initials: "JD",
            name: "John Doe",
            email: "john@example.com",
            phone: "9876543210",
            role: "Admin",
            salary: nil,
            note: "Owner account",
            avatarColor: .blue
        ),
        UserModel(
            initials: "SS",
            name: "Sarah Smith",
            email: "sarah@example.com",
            phone: "9123456789",
            role: "Manager",
            salary: "₹35,000",
            note: "",
            avatarColor: .purple
        ),
        UserModel(
            initials: "MJ",
            name: "Mike Johnson",
            email: "mike@example.com",
            phone: "9000011111",
            role: "Staff",
            salary: "₹25,000",
            note: "",
            avatarColor: .gray
        )
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // ➕ ADD USER BUTTON
                Button {
                    path.append(RootManager.addUser)
                } label: {
                    HStack {
                        Image(systemName: "plus")
                        Text("Add User")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(14)
                }

                // 👥 USER LIST
                ForEach(users) { user in
                    Button {
                        path.append(RootManager.userDetails(user))
                    } label: {
                        userRow(user)
                    }
                    .buttonStyle(.plain)
                }

                Spacer(minLength: 20)

                Text("User Roles & Permissions")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Manage Users")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - User Row
    private func userRow(_ user: UserModel) -> some View {
        HStack(spacing: 14) {

            Circle()
                .fill(user.avatarColor)
                .frame(width: 44, height: 44)
                .overlay(
                    Text(user.initials)
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                )

            VStack(alignment: .leading, spacing: 2) {
                Text(user.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text(user.email)
                    .font(.caption)
                    .foregroundColor(.secondary)

                if let salary = user.salary {
                    Text("Salary: \(salary)")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            Text(user.role)
                .font(.caption)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(user.avatarColor.opacity(0.15))
                .foregroundColor(user.avatarColor)
                .cornerRadius(12)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
    }
}
