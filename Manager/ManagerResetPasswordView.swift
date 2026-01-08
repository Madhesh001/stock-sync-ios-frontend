import SwiftUI

struct ManagerResetPasswordView: View {

    @State private var otp = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""
    @State private var goToSuccess = false
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            VStack(spacing: 16) {
                Text("Reset Password")
                    .font(.headline)

                inputField("OTP Code", "Enter 6-digit code", text: $otp)
                inputField("New Password", "Enter new password", text: $newPassword, secure: true)
                inputField("Confirm New Password", "Confirm new password", text: $confirmPassword, secure: true)

                Button {
                    goToSuccess = true
                } label: {
                    Text("Reset Password")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
            }
            .padding(24)
            .background(Color.white)
            .cornerRadius(22)
            .shadow(color: .black.opacity(0.1), radius: 12)

            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .navigationDestination(isPresented: $goToSuccess) {
            PasswordUpdatedView(path: $path)
        }
    }

    private func inputField(
        _ title: String,
        _ placeholder: String,
        text: Binding<String>,
        secure: Bool = false
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            if secure {
                SecureField(placeholder, text: text)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
            } else {
                TextField(placeholder, text: text)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
            }
        }
    }
}
