import SwiftUI

struct AdminLoginView: View {

    @State private var email = ""
    @State private var password = ""

    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 20) {

            Spacer().frame(height: 40)

            Image(systemName: "cube.box")
                .font(.system(size: 50))
                .foregroundColor(.blue)

            Text("Welcome Back")
                .font(.title)
                .fontWeight(.bold)

            Text("Sign in to continue")
                .foregroundColor(.gray)

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            NavigationLink("Forgot Password?") {
                ForgotPasswordView(path: $path)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // ✅ LOGIN (NAVIGATION-PATH BASED)
            Button {
                path.removeLast(path.count)   // clear Admin Login
                path.append(RootManager.adminDashboard)

            } label: {
                Text("Login")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }

            HStack {
                Text("Don't have an account?")
                NavigationLink("Sign up") {
                    AdminSignupView(path: $path)
                }
            }
            .font(.footnote)

            Spacer()
        }
        .padding()
        .navigationTitle("Admin Login")
        .navigationBarTitleDisplayMode(.inline)
    }
}
//import SwiftUI
//
//struct AdminLoginView: View {
//
//    @Binding var path: NavigationPath
//    @State private var email = ""
//    @State private var password = ""
//
//    var body: some View {
//        VStack(spacing: 20) {
//
//            Text("Admin Login")
//                .font(.title)
//                .bold()
//
//            TextField("Email", text: $email)
//                .textFieldStyle(.roundedBorder)
//
//            SecureField("Password", text: $password)
//                .textFieldStyle(.roundedBorder)
//
//            Button("Login") {
//                // ✅ GO TO DASHBOARD
//                path.append(RootManager.adminDashboard)
//            }
//            .buttonStyle(.borderedProminent)
//
//            Button("Forgot Password?") {
//                path.append(RootManager.managerForgotPassword)
//            }
//        }
//        .padding()
//        .navigationBarBackButtonHidden(true)
//    }
//}
