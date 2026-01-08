import SwiftUI

struct AdminManageUsersView: View {

    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 16) {

            // 🔝 Top Bar
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.black)
                }

                Text("Manage Users")
                    .font(.headline)
                    .padding(.leading, 8)

                Spacer()
            }
            .padding()

            // ➕ Add User Button
            NavigationLink(destination: AdminAddUserView()) {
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
            .padding(.horizontal)

            // 👥 User List
            ScrollView {
                VStack(spacing: 14) {

                    // ADMIN
                    NavigationLink {
                        AdminUserDetailsView(
                            user: UserModel(
                                initials: "JD",
                                name: "John Doe",
                                email: "john@example.com",
                                phone: "+91 98765 43210",
                                role: "Admin",
                                salary: nil,
                                note: "Shop Owner",
                                avatarColor: .blue
                            )
                        )
                    } label: {
                        userCard(
                            initials: "JD",
                            name: "John Doe",
                            email: "john@example.com",
                            role: "Admin",
                            salary: nil,
                            roleColor: .blue
                        )
                    }

                    // MANAGER
                    NavigationLink {
                        AdminUserDetailsView(
                            user: UserModel(
                                initials: "SS",
                                name: "Sarah Smith",
                                email: "sarah@example.com",
                                phone: "+91 98765 43211",
                                role: "Manager",
                                salary: "₹35,000",
                                note: "Handles inventory and orders",
                                avatarColor: .purple
                            )
                        )
                    } label: {
                        userCard(
                            initials: "SS",
                            name: "Sarah Smith",
                            email: "sarah@example.com",
                            role: "Manager",
                            salary: "₹35,000",
                            roleColor: .purple
                        )
                    }

                    // STAFF
                    NavigationLink {
                        AdminUserDetailsView(
                            user: UserModel(
                                initials: "MJ",
                                name: "Mike Johnson",
                                email: "mike@example.com",
                                phone: "+91 98765 43212",
                                role: "Staff",
                                salary: "₹25,000",
                                note: "Sales counter staff",
                                avatarColor: .gray
                            )
                        )
                    } label: {
                        userCard(
                            initials: "MJ",
                            name: "Mike Johnson",
                            email: "mike@example.com",
                            role: "Staff",
                            salary: "₹25,000",
                            roleColor: .gray
                        )
                    }
                }
                .padding()
            }

            Spacer()

            NavigationLink(destination: UserRolesPermissionsView()) {
                Text("User Roles & Permissions")
                    .font(.footnote)
                    .foregroundColor(.gray)
            }
            .padding(.bottom, 12)

        }
        .background(Color(.systemGroupedBackground))
        .navigationBarBackButtonHidden(true)
    }

    // 🔹 User Card (UNCHANGED)
    private func userCard(
        initials: String,
        name: String,
        email: String,
        role: String,
        salary: String?,
        roleColor: Color
    ) -> some View {

        HStack(spacing: 12) {
            Circle()
                .fill(Color.blue)
                .frame(width: 44, height: 44)
                .overlay(
                    Text(initials)
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .fontWeight(.semibold)

                Text(email)
                    .font(.caption)
                    .foregroundColor(.gray)

                if let salary {
                    Text("Salary: \(salary)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }

            Spacer()

            Text(role)
                .font(.caption)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(roleColor.opacity(0.15))
                .foregroundColor(roleColor)
                .cornerRadius(10)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
    }
}
