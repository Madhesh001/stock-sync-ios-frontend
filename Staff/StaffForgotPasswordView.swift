import SwiftUI

struct StaffForgotPasswordView: View {

    @Environment(\.dismiss) private var dismiss
    @Binding var path: NavigationPath

    @State private var email = ""
    @State private var code = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""

    @State private var step: Step = .email
    @State private var showAlert = false
    @State private var alertMessage = ""

    enum Step {
        case email
        case verifyCode
        case resetPassword
    }

    var body: some View {
        VStack(spacing: 24) {

            // 🔹 TITLE
            Text("Forgot Password")
                .font(.title2)
                .fontWeight(.semibold)

            Text(subtitleText)
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)

            // 🔹 STEP CONTENT
            Group {
                if step == .email {
                    emailView
                } else if step == .verifyCode {
                    codeView
                } else {
                    resetPasswordView
                }
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
        .alert(alertMessage, isPresented: $showAlert) {
            Button("OK") {
                if alertMessage == "Password successfully changed" {
                    dismiss()
                }
            }
        }
    }

    // MARK: - STEP VIEWS

    private var emailView: some View {
        VStack(spacing: 16) {

            TextField("Enter your email", text: $email)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

            Button("Send Code") {
                if email.isEmpty {
                    show("Please enter your email")
                } else {
                    step = .verifyCode
                    show("Verification code sent to your email")
                }
            }
            .buttonStyle(primaryButton)
        }
    }

    private var codeView: some View {
        VStack(spacing: 16) {

            TextField("Enter verification code", text: $code)
                .keyboardType(.numberPad)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

            Button("Verify Code") {
                if code.isEmpty {
                    show("Please enter the verification code")
                } else {
                    step = .resetPassword
                }
            }
            .buttonStyle(primaryButton)
        }
    }

    private var resetPasswordView: some View {
        VStack(spacing: 16) {

            SecureField("New password", text: $newPassword)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

            SecureField("Confirm new password", text: $confirmPassword)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)

            Button("Reset Password") {
                if newPassword.isEmpty || confirmPassword.isEmpty {
                    show("Please fill all fields")
                } else if newPassword != confirmPassword {
                    show("Passwords do not match")
                } else {
                    show("Password successfully changed")
                }
            }
            .buttonStyle(primaryButton)
        }
    }

    // MARK: - HELPERS

    private var subtitleText: String {
        switch step {
        case .email:
            return "Enter your registered email to receive a verification code."
        case .verifyCode:
            return "Enter the verification code sent to your email."
        case .resetPassword:
            return "Set a new password for your account."
        }
    }

    private func show(_ message: String) {
        alertMessage = message
        showAlert = true
    }

    private var primaryButton: some ButtonStyle {
        FilledButtonStyle()
    }
}

// MARK: - Button Style
struct FilledButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(14)
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}
