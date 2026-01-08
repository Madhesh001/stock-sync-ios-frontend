import SwiftUI

struct ChangePasswordView: View {

    @State private var current = ""
    @State private var newPass = ""
    @State private var confirm = ""

    // 🔔 Alert state
    @State private var showSuccessAlert = false

    var body: some View {
        VStack(spacing: 20) {

            SecureField("Current Password", text: $current)
                .textFieldStyle(.roundedBorder)

            SecureField("New Password", text: $newPass)
                .textFieldStyle(.roundedBorder)

            SecureField("Confirm New Password", text: $confirm)
                .textFieldStyle(.roundedBorder)

            Button("Save Password") {
                // ✅ Here you would normally validate & call API
                // For now, just show success message
                showSuccessAlert = true
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(14)

            Spacer()
        }
        .padding()
        .navigationTitle("Change Password")
        .navigationBarTitleDisplayMode(.inline)

        // ✅ Success Alert
        .alert("Success", isPresented: $showSuccessAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Password successfully changed")
        }
    }
}
