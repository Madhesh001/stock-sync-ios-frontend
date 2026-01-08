import SwiftUI

struct StaffProfileView: View {

    @State private var showLogoutAlert = false
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(spacing: 20) {

                    // 👤 PROFILE CARD
                    VStack(spacing: 12) {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 72, height: 72)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .foregroundColor(.white)
                                    .font(.system(size: 32))
                            )

                        Text("Staff")
                            .font(.headline)

                        Text("Staff")
                            .font(.caption)
                            .foregroundColor(.gray)

                        Text("MediCare Pharmacy")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .cornerRadius(18)

                    // ⚙️ SETTINGS LIST
                    VStack(spacing: 0) {

                        NavigationLink {
                            StaffPersonalInfoView()
                        } label: {
                            settingsRow(icon: "person", title: "Personal Info")
                        }

                        Divider()

                        NavigationLink {
                            StaffChangePasswordView()
                        } label: {
                            settingsRow(icon: "lock", title: "Change Password")
                        }

                        Divider()

                        NavigationLink {
                            StaffHelpFAQView()
                        } label: {
                            settingsRow(icon: "questionmark.circle", title: "Help & FAQ")
                        }

                        Divider()

                        NavigationLink {
                            StaffThemeView()
                        } label: {
                            settingsRow(icon: "paintbrush", title: "Theme")
                        }
                    }
                    .background(Color.white)
                    .cornerRadius(18)

                    // 🚪 LOGOUT BUTTON
                    Button {
                        showLogoutAlert = true
                    } label: {
                        HStack {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                            Text("Log Out")
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(14)
                    }
                    .padding(.top, 12)
                }
                .padding()
            }
        }
        .background(Color(.systemGroupedBackground))

        // 🚫 BACK BUTTON REMOVED
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)

        // 🔴 LOGOUT ALERT
        .alert("Log Out?", isPresented: $showLogoutAlert) {

            Button("Cancel", role: .cancel) { }

            Button("Log Out", role: .destructive) {
                // ✅ CORRECT LOGOUT
                path = NavigationPath()
            }

        } message: {
            Text("Are you sure you want to log out?")
        }
    }

    // 🔹 SETTINGS ROW
    private func settingsRow(icon: String, title: String) -> some View {
        HStack {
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
