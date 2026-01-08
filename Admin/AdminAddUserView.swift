import SwiftUI

struct AdminAddUserView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var email = ""
    @State private var selectedRole = ""
    @State private var password = ""
    @State private var salary = ""

    let roles = ["Admin", "Manager", "Staff"]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // MARK: - Name
                inputSection(title: "Name") {
                    TextField("Enter name", text: $name)
                        .textContentType(.name)
                }

                // MARK: - Email
                inputSection(title: "Email") {
                    TextField("Enter email", text: $email)
                        .keyboardType(.emailAddress)
                        .textContentType(.emailAddress)
                }

                // MARK: - Role
                inputSection(title: "Role") {
                    Menu {
                        ForEach(roles, id: \.self) { role in
                            Button(role) {
                                selectedRole = role
                            }
                        }
                    } label: {
                        HStack {
                            Text(selectedRole.isEmpty ? "Select role" : selectedRole)
                                .foregroundColor(
                                    selectedRole.isEmpty ? .gray : .primary
                                )
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.2))
                        )
                    }
                }

                // MARK: - Initial Password
                inputSection(title: "Initial Password") {
                    SecureField("Create initial password", text: $password)
                }

                // MARK: - Monthly Salary
                inputSection(title: "Monthly Salary") {
                    TextField("Enter salary amount", text: $salary)
                        .keyboardType(.numberPad)
                }

                // ℹ️ Info Note
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "info.circle")
                        .foregroundColor(.blue)

                    Text("Admin will share login details with the user.")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
                .padding()
                .background(Color.blue.opacity(0.08))
                .cornerRadius(12)

                // ✅ Create User Button
                Button {
                    // Later: API / DB save
                    dismiss()
                } label: {
                    Text("Create User")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Add User")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Reusable Input Section
    private func inputSection<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {

        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)

            content()   // ✅ FIX IS HERE
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.2))
                )
        }
    }
}
