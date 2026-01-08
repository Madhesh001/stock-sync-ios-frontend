import SwiftUI

struct ManagerPasswordUpdatedView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            Circle()
                .fill(Color.green)
                .frame(width: 80, height: 80)
                .overlay(
                    Image(systemName: "checkmark")
                        .foregroundColor(.white)
                        .font(.system(size: 36, weight: .bold))
                )

            Text("Password Updated!")
                .font(.title3)
                .fontWeight(.bold)

            Text("Your password has been reset successfully.")
                .foregroundColor(.gray)

            Button {
                dismissToLogin()
            } label: {
                Text("Back to Login")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }
            .padding(.horizontal)

            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground))
    }

    private func dismissToLogin() {
        dismiss()
        dismiss()
        dismiss()
    }
}
