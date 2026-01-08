import SwiftUI

struct StaffPersonalInfoView: View {

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // 🏪 SHOP INFORMATION
                sectionHeader("Shop Information")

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

                // 👤 OWNER INFORMATION
                sectionHeader("My Information")

                infoCard(
                    icon: "person",
                    title: "Staff Name",
                    value: "naveen"
                )

                infoCard(
                    icon: "envelope",
                    title: "Email",
                    value: "naveen.it@medicare.com"
                )

                infoCard(
                    icon: "phone",
                    title: "Phone",
                    value: "+91 98765 43210"
                )

                infoCard(
                    icon: "location",
                    title: "Address",
                    value: "123 Main Street, Mumbai, Maharashtra 400001"
                )
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Personal Info")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - SECTION HEADER
    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.caption)
            .foregroundColor(.gray)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 4)
    }

    // MARK: - INFO CARD
    private func infoCard(icon: String, title: String, value: String) -> some View {
        HStack(spacing: 12) {

            Image(systemName: icon)
                .foregroundColor(.gray)
                .frame(width: 36, height: 36)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.gray)

                Text(value)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.black)
            }

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
    }
}
