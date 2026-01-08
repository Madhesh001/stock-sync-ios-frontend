import SwiftUI

struct ManagerForgotPasswordView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var email = ""
    @State private var goToReset = false
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            VStack(spacing: 16) {
                Text("Forgot Password")
                    .font(.headline)

                Text("Enter your email to receive a reset code")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Email")
                        .font(.caption)
                        .foregroundColor(.gray)

                    TextField("Enter your email", text: $email)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                }

                Button {
                    goToReset = true
                } label: {
                    Text("Send Reset Code")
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
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $goToReset) {
            ManagerResetPasswordView(path: $path)
        }
    }
}
