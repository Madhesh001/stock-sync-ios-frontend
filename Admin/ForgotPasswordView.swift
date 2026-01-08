import SwiftUI

struct ForgotPasswordView: View {

    @State private var email = ""
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {

            Text("Enter your email to receive a reset code")
                .foregroundColor(.gray)

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)

            NavigationLink("Send Reset Code") {
                ResetPasswordView(path: $path)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationTitle("Forgot Password")
    }
}
