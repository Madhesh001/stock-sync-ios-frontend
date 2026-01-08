import SwiftUI

struct ManagerChangePasswordView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""

    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        VStack(spacing: 24) {

            // Current Password
            VStack(alignment: .leading, spacing: 8) {
                Text("Current Password")
                    .font(.caption)
                    .foregroundColor(.gray)

                SecureField("Enter current password", text: $currentPassword)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
            }

            // New Password
            VStack(alignment: .leading, spacing: 8) {
                Text("New Password")
                    .font(.caption)
                    .foregroundColor(.gray)

                SecureField("Enter new password", text: $newPassword)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
            }

            // Confirm Password
            VStack(alignment: .leading, spacing: 8) {
                Text("Confirm New Password")
                    .font(.caption)
                    .foregroundColor(.gray)

                SecureField("Confirm new password", text: $confirmPassword)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
            }

            // Save Button
            Button {
                handleSave()
            } label: {
                Text("Save Password")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }
            .padding(.top, 12)

            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Change Password")
        .navigationBarTitleDisplayMode(.inline)
        .alert(alertMessage, isPresented: $showAlert) {
            Button("OK") {
                if alertMessage == "Password successfully changed" {
                    dismiss()   // go back after success
                }
            }
        }
    }

    // ✅ Validation logic (UI only)
    private func handleSave() {
        if currentPassword.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty {
            alertMessage = "Please enter all fields"
            showAlert = true
            return
        }

        if newPassword != confirmPassword {
            alertMessage = "New password and confirm password do not match"
            showAlert = true
            return
        }

        alertMessage = "Password successfully changed"
        showAlert = true
    }
}
