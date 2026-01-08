import SwiftUI

struct AdminSignupView: View {

    @Environment(\.dismiss) private var dismiss
    @Binding var path: NavigationPath

    @State private var shopName = ""
    @State private var shopCategory = "Select category"
    @State private var ownerName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""

    @State private var showAccountCreated = false

    let categories = [
        "Grocery",
        "Pharmacy",
        "Clothing",
        "Electronics",
        "Hardware",
        "Stationery"
    ]

    var body: some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 13) {

                    // Shop Name
                    fieldTitle("Shop Name")
                    textField("Enter shop name", text: $shopName)

                    // Shop Category
                    fieldTitle("Shop Category")
                    Menu {
                        ForEach(categories, id: \.self) { category in
                            Button(category) {
                                shopCategory = category
                            }
                        }
                    } label: {
                        HStack {
                            Text(shopCategory)
                                .foregroundColor(
                                    shopCategory == "Select category" ? .gray : .black
                                )
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.2))
                        )
                    }

                    // Owner Name
                    fieldTitle("Owner Name")
                    textField("Enter your name", text: $ownerName)

                    // Email
                    fieldTitle("Email")
                    textField("Enter your email", text: $email)
                        .keyboardType(.emailAddress)

                    // Password
                    fieldTitle("Password")
                    secureField("Create password", text: $password)

                    // Confirm Password
                    fieldTitle("Confirm Password")
                    secureField("Confirm password", text: $confirmPassword)

                    // Info Note
                    Text("This creates the main owner account for this shop.")
                        .font(.footnote)
                        .foregroundColor(.blue)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue.opacity(0.08))
                        .cornerRadius(12)

                    // Create Account Button
                    Button {
                        showAccountCreated = true
                    } label: {
                        Text("Create Account")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(14)
                    }
                    .padding(.top, 10)

                    Spacer()
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Create Owner Account")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                    }
                }
            }
            .navigationDestination(isPresented: $showAccountCreated) {
                AccountCreatedView(path: $path)
            }
        
    }

    // MARK: - Reusable UI

    private func fieldTitle(_ title: String) -> some View {
        Text(title)
            .font(.footnote)
            .foregroundColor(.gray)
    }

    private func textField(_ placeholder: String, text: Binding<String>) -> some View {
        TextField(placeholder, text: text)
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.2))
            )
    }

    private func secureField(_ placeholder: String, text: Binding<String>) -> some View {
        SecureField(placeholder, text: text)
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.2))
            )
    }
}
