import SwiftUI

struct AdminProfileView: View {

    @Binding var path: NavigationPath
    let onLogout: () -> Void

    @State private var showLogoutConfirm = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                Text("Profile & Settings")
                    .font(.title2)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)

                profileCard()

                VStack(spacing: 0) {

                    Button {
                        path.append(RootManager.personalInfo)
                    } label: {
                        settingsRow("Personal Info", "person")
                    }

                    Divider()

                    Button {
                        path.append(RootManager.changePassword)
                    } label: {
                        settingsRow("Change Password", "gearshape")
                    }

                    Divider()

                    Button {
                        path.append(RootManager.helpFAQ)
                    } label: {
                        settingsRow("Help & FAQ", "questionmark.circle")
                    }

                    Divider()

                    Button {
                        path.append(RootManager.theme)
                    } label: {
                        settingsRow("Theme", "paintbrush")
                    }

                    Divider()

                    Button {
                        path.append(RootManager.feedback)
                    } label: {
                        settingsRow("Feedback & Rating", "star")
                    }

                    Divider()

                    Button {
                        path.append(RootManager.terms)
                    } label: {
                        settingsRow("Terms & Conditions", "doc.text")
                    }

                    Divider()

                    Button {
                        path.append(RootManager.updates)
                    } label: {
                        settingsRow("Check for updates", "arrow.triangle.2.circlepath")
                    }
                }
                .background(Color.white)
                .cornerRadius(18)
                .shadow(color: .black.opacity(0.05), radius: 6)

                logoutButton()
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .confirmationDialog(
            "Are you sure you want to log out?",
            isPresented: $showLogoutConfirm
        ) {
            Button("Log Out", role: .destructive) {
                onLogout()
            }
            Button("Cancel", role: .cancel) {}
        }
    }

    // UI HELPERS (UNCHANGED)

    private func profileCard() -> some View {
        VStack(spacing: 10) {
            Circle()
                .fill(Color.blue)
                .frame(width: 90, height: 90)
                .overlay(
                    Image(systemName: "person")
                        .foregroundColor(.white)
                        .font(.system(size: 40))
                )

            Text("John Doe").font(.headline)
            Text("Admin (Owner)").foregroundColor(.gray)
            Text("MediCare Pharmacy").foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(18)
        .shadow(radius: 6)
    }

    private func logoutButton() -> some View {
        Button {
            showLogoutConfirm = true
        } label: {
            HStack {
                Image(systemName: "arrow.right.square")
                Text("Log Out").fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(16)
        }
        .padding(.top, 10)
    }

    private func settingsRow(_ title: String, _ icon: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .foregroundColor(.gray)
                .frame(width: 24)

            Text(title)
                .foregroundColor(.black)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
    }
}
