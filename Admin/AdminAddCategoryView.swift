import SwiftUI

struct AdminAddCategoryView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var categoryName: String = ""
    @State private var showSuccessAlert = false

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            // 🏷️ Category Input Section
            VStack(alignment: .leading, spacing: 8) {

                Text("Category Name")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                TextField("Enter category name", text: $categoryName)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.2))
                    )
            }

            // 💾 Save Button
            Button {
                // Later: API / DB save
                showSuccessAlert = true
            } label: {
                Text("Save Category")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Add Category")
        .navigationBarTitleDisplayMode(.inline)

        // ✅ Success Message
        .alert("Success", isPresented: $showSuccessAlert) {
            Button("OK") {
                dismiss()   // 👈 Go back to Categories page
            }
        } message: {
            Text("Category added successfully")
        }
    }
}
