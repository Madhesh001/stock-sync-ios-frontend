import SwiftUI

struct WelcomeView: View {

    @Binding var path: NavigationPath

    var body: some View {

        ScrollView {
            VStack(spacing: 24) {

                Image(systemName: "cube.box")
                    .font(.system(size: 42))
                    .foregroundColor(.blue)

                Text("Welcome to Inventory\nManager")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)

                Text("Select your login type to continue")
                    .foregroundColor(.gray)

                // ADMIN LOGIN
                card(
                    icon: "shield",
                    title: "Admin Login",
                    desc: "Full access to manage users, inventory, insights, and system settings.",
                    color: .blue
                ) {
                    Button("Access Dashboard") {
                        path.append(RootManager.adminlogin)
                    }
                    .buttonStyle(.borderedProminent)
                }

                // USER LOGIN
                card(
                    icon: "person.2",
                    title: "User Login",
                    desc: "Restricted access for Managers and Staff to view and manage products.",
                    color: .green
                ) {
                    Button("Staff Portal") {
                        path.append(RootManager.userlogin)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                }
            }
            .padding()
        }
    }

    private func card(
        icon: String,
        title: String,
        desc: String,
        color: Color,
        @ViewBuilder action: () -> some View
    ) -> some View {
        VStack(spacing: 16) {
            Circle()
                .fill(color.opacity(0.15))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: icon)
                        .foregroundColor(color)
                )

            Text(title).font(.headline)

            Text(desc)
                .font(.footnote)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)

            action()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.05), radius: 6)
    }
}
//import SwiftUI
//
//struct WelcomeView: View {
//
//    @Binding var path: NavigationPath
//
//    var body: some View {
//        VStack(spacing: 30) {
//
//            Text("Welcome")
//                .font(.largeTitle)
//                .bold()
//
//            Button("Admin Login") {
//                path.append(RootManager.adminlogin)
//            }
//
//            Button("User Login") {
//                path.append(RootManager.userlogin)
//            }
//        }
//        .padding()
//    }
//}
