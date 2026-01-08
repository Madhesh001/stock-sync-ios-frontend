import SwiftUI

struct ManagerProfileView: View {

    @State private var showLogoutAlert = false
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 0) {

            VStack(spacing: 24) {

                // 🔝 TITLE
                Text("Profile & Settings")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                // 👤 PROFILE CARD
                VStack(spacing: 10) {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 90, height: 90)
                        .overlay(
                            Image(systemName: "person.fill")
                                .foregroundColor(.white)
                                .font(.system(size: 36))
                        )

                    Text("Manager")
                        .font(.headline)

                    Text("Manager")
                        .foregroundColor(.gray)

                    Text("MediCare Pharmacy")
                        .foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .padding(.horizontal)

                // ⚙️ SETTINGS LIST
                VStack(spacing: 0) {
                    NavigationLink {
                        ManagerPersonalInfoView()
                    } label: {
                        settingsRow(icon: "person", title: "Personal Info")
                    }

                    Divider()

                    NavigationLink {
                        ManagerChangePasswordView()
                    } label: {
                        settingsRow(icon: "lock", title: "Change Password")
                    }

                    Divider()

                    NavigationLink {
                        ManagerHelpFAQView()
                    } label: {
                        settingsRow(icon: "questionmark.circle", title: "Help & FAQ")
                    }

                    Divider()

                    NavigationLink {
                        ManagerThemeView()
                    } label: {
                        settingsRow(icon: "paintbrush", title: "Theme")
                    }
                }
                .background(Color.white)
                .cornerRadius(16)
                .padding(.horizontal)

                Spacer()

                // 🔴 LOGOUT BUTTON
                Button {
                    showLogoutAlert = true
                } label: {
                    HStack {
                        Image(systemName: "arrow.right.square")
                        Text("Log Out")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(14)
                }
                .padding(.horizontal)
                .padding(.bottom, 16)
                .alert("Log Out?", isPresented: $showLogoutAlert) {

                    Button("Cancel", role: .cancel) { }

                    Button("Log Out", role: .destructive) {
                        // ✅ LOGOUT → BACK TO WELCOME
                        path = NavigationPath()
                    }

                } message: {
                    Text("Are you sure you want to log out?")
                }
            }
            .padding(.top)
            .background(Color(.systemGroupedBackground))
        }

        // 🚫 BACK BUTTON COMPLETELY REMOVED
        .navigationBarBackButtonHidden(true)
        .navigationBarTitle("")
        .navigationBarHidden(true)
    }

    // 🔹 SETTINGS ROW
    private func settingsRow(icon: String, title: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.gray)

            Text(title)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
    }
}
