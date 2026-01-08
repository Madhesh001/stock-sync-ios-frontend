import SwiftUI

struct ResetPasswordView: View {
    @Binding var path: NavigationPath

    @State private var otp = ""
    @State private var pass = ""
    @State private var confirm = ""

    var body: some View {
        VStack(spacing: 16) {

            TextField("OTP Code", text: $otp)
                .textFieldStyle(.roundedBorder)

            SecureField("New Password", text: $pass)
                .textFieldStyle(.roundedBorder)

            SecureField("Confirm New Password", text: $confirm)
                .textFieldStyle(.roundedBorder)

            NavigationLink("Reset Password") {
                PasswordUpdatedView(path: $path)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationTitle("Reset Password")
    }
}
