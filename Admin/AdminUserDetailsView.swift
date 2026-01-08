import SwiftUI

struct AdminUserDetailsView: View {

    @Environment(\.dismiss) private var dismiss
    let user: UserModel

    @State private var showRemoveConfirm = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // 🔝 Profile Card
                VStack(spacing: 12) {
                    Circle()
                        .fill(user.avatarColor)
                        .frame(width: 90, height: 90)
                        .overlay(
                            Text(user.initials)
                                .foregroundColor(.white)
                                .font(.title)
                                .fontWeight(.bold)
                        )

                    Text(user.name)
                        .font(.headline)

                    Text(user.role)
                        .font(.caption)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(user.avatarColor.opacity(0.15))
                        .foregroundColor(user.avatarColor)
                        .cornerRadius(12)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white)
                .cornerRadius(16)

                // 📞 Contact Information
                sectionTitle("Contact Information")
                infoCard {
                    infoRow("envelope", "Email", user.email)
                    infoRow("phone", "Phone", user.phone)
                }

                // 💼 Employment Details (Not for Admin)
                if let salary = user.salary {
                    sectionTitle("Employment Details")
                    infoCard {
                        infoRow("dollarsign.circle", "Monthly Salary", salary)
                    }
                }

                // 📝 Notes
                sectionTitle("Notes")
                infoCard {
                    infoRow("doc.text", "", user.note)
                }

                // 🔴 Remove User (Only for Manager / Staff)
                if user.role != "Admin" {
                    Button {
                        showRemoveConfirm = true
                    } label: {
                        Label("Remove User", systemImage: "trash")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(14)
                    }
                }

                // 🔵 Admin Info
                if user.role == "Admin" {
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: "shield.fill")
                            .foregroundColor(.blue)

                        Text("This is the main owner account with full access to all features.")
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                    .padding()
                    .background(Color.blue.opacity(0.08))
                    .cornerRadius(12)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(user.role == "Admin" ? "Admin Details" : "User Details")
        .navigationBarTitleDisplayMode(.inline)

        // ❗ Remove Confirmation
        .alert("Remove User", isPresented: $showRemoveConfirm) {
            Button("Cancel", role: .cancel) { }
            Button("Remove", role: .destructive) {
                dismiss()
            }
        } message: {
            Text("Are you sure you want to remove this user?")
        }
    }

    // MARK: - UI Helpers

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.caption)
            .foregroundColor(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func infoCard<Content: View>(
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(spacing: 0) {
            content()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
    }

    private func infoRow(
        _ icon: String,
        _ title: String,
        _ value: String
    ) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.gray)
                .frame(width: 22)

            VStack(alignment: .leading, spacing: 2) {
                if !title.isEmpty {
                    Text(title)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Text(value)
                    .font(.subheadline)
            }
            Spacer()
        }
        .padding(.vertical, 6)
    }
}
