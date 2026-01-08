import SwiftUI

struct PersonalInfoView: View {

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                Text("VISIBLE")
                    .foregroundColor(.red)

                // MARK: - SHOP INFORMATION
                sectionHeader("Shop Information")

                infoCard([
                    AnyView(infoRow(
                        icon: "building.2",
                        title: "Shop Name",
                        value: "MediCare Pharmacy"
                    )),
                    AnyView(divider()),
                    AnyView(infoRow(
                        icon: "tag",
                        title: "Shop Category",
                        value: "Pharmacy"
                    ))
                ])


                // MARK: - OWNER INFORMATION
                sectionHeader("Owner Information")

                infoCard([
                    AnyView(infoRow(
                        icon: "person",
                        title: "Owner Name",
                        value: "John Doe"
                    )),
                    AnyView(divider()),
                    AnyView(infoRow(
                        icon: "envelope",
                        title: "Email",
                        value: "john.doe@medicare.com"
                    )),
                    AnyView(divider()),
                    AnyView(infoRow(
                        icon: "phone",
                        title: "Phone",
                        value: "+91 98765 43210"
                    )),
                    AnyView(divider()),
                    AnyView(infoRow(
                        icon: "location",
                        title: "Address",
                        value: "123 Main Street, Mumbai,\nMaharashtra 400001"
                    ))
                ])

            }
            .padding(.horizontal)
            .padding(.top, 16)
            .padding(.bottom, 30)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Personal Info")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Section Header
    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 4)
    }

    // MARK: - Card Container
    private func infoCard(_ content: [AnyView]) -> some View {
        VStack(spacing: 0) {
            ForEach(0..<content.count, id: \.self) { index in
                content[index]
            }
        }
        .background(Color.white)
        .cornerRadius(18)
        .shadow(radius: 6)
    }



    // MARK: - Divider
    private func divider() -> some View {
        Divider()
            .padding(.leading, 60)
    }

    // MARK: - Info Row
    private func infoRow(
        icon: String,
        title: String,
        value: String
    ) -> some View {
        HStack(alignment: .top, spacing: 14) {

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.blue.opacity(0.12))
                    .frame(width: 40, height: 40)

                Image(systemName: icon)
                    .foregroundColor(.blue)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text(value)
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.leading)
            }

            Spacer()
        }
        .padding(.vertical, 14)
        .padding(.horizontal)
    }
}
