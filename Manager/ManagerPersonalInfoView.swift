import SwiftUI

struct ManagerPersonalInfoView: View {

    var body: some View {
        VStack(spacing: 24) {

            // Shop Information
            VStack(alignment: .leading, spacing: 12) {
                Text("Shop Information")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.horizontal)

                infoCard(
                    icon: "building.2",
                    title: "Shop Name",
                    value: "MediCare Pharmacy"
                )

                infoCard(
                    icon: "tag",
                    title: "Shop Category",
                    value: "Pharmacy"
                )
            }

            // Owner Information
            VStack(alignment: .leading, spacing: 12) {
                Text("My Information")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.horizontal)

                infoCard(
                    icon: "person",
                    title: "Manager Name",
                    value: "vijay"
                )

                infoCard(
                    icon: "envelope",
                    title: "Email",
                    value: "vijay.cse@medicare.com"
                )

                infoCard(
                    icon: "phone",
                    title: "Phone",
                    value: "+91 98765 43210"
                )

                infoCard(
                    icon: "location",
                    title: "Address",
                    value: "123 Main Street, Mumbai,\nMaharashtra 400001"
                )
            }

            Spacer()
        }
        .padding(.top)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Personal Info")
        .navigationBarTitleDisplayMode(.inline)
    }

    // Reusable card
    private func infoCard(icon: String, title: String, value: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .frame(width: 36, height: 36)
                .background(Color.gray.opacity(0.15))
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.gray)

                Text(value)
                    .font(.body)
                    .fontWeight(.medium)
            }

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
        .padding(.horizontal)
    }
}
