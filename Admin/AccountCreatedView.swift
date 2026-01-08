import SwiftUI

struct AccountCreatedView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)

            Text("Account Created!")
                .font(.title)
                .fontWeight(.bold)

            Text("Your account has been created successfully.")
                .foregroundColor(.gray)

            NavigationLink("Continue to Login") {
                AdminLoginView(path: $path)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
        .navigationBarBackButtonHidden(true)
    }
}
