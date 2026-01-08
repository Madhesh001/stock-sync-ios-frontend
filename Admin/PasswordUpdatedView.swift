import SwiftUI

struct PasswordUpdatedView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 24) {

            Circle()
                .fill(Color.green)
                .frame(width: 80, height: 80)
                .overlay(Image(systemName: "checkmark").foregroundColor(.white))

            Text("Password Updated!")
                .font(.title)
                .fontWeight(.bold)

            Text("Your password has been reset successfully.")
                .foregroundColor(.gray)

            NavigationLink("Back to Login") {
                WelcomeView(path:$path)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
