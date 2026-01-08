import SwiftUI

struct UserLoginView: View {

    @Binding var path: NavigationPath

    @State private var selectedRole: UserRole = .manager
    @State private var email = ""
    @State private var password = ""

    enum UserRole: String, CaseIterable {
        case manager = "Manager"
        case staff = "Staff"
    }

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            VStack {
                Spacer()

                VStack(spacing: 22) {

                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.blue)
                        .frame(width: 64, height: 64)

                    Text("User Login")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Manager or Staff access")
                        .foregroundColor(.gray)

                    // ROLE PICKER
                    Picker("Role", selection: $selectedRole) {
                        ForEach(UserRole.allCases, id: \.self) { role in
                            Text(role.rawValue).tag(role)
                        }
                    }
                    .pickerStyle(.segmented)

                    // EMAIL
                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)

                    // PASSWORD
                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)

                    // 🔹 FORGOT PASSWORD
                    Button {
                        if selectedRole == .manager {
                            path.append(RootManager.managerForgotPassword)
                        } else {
                            path.append(RootManager.staffForgotPassword)
                        }
                    } label: {
                        Text("Forgot Password?")
                            .font(.caption)
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }

                    // LOGIN BUTTON
                    Button {
                        handleLogin()
                    } label: {
                        Text("Login")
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

                Spacer()
            }
            .padding()
        }
    }

    // LOGIN HANDLER
    private func handleLogin() {
        if selectedRole == .manager {
            path.append(RootManager.managerDashboard)
        } else {
            path.append(RootManager.staffDashboard)
        }
    }
}
