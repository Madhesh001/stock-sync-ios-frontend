import SwiftUI

struct StaffThemeView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var selectedColor: Color = .blue

    // Accent colors with names
    private let colors: [(name: String, color: Color)] = [
        ("Blue", .blue),
        ("Green", .green),
        ("Red", .red),
        ("Orange", .orange),
        ("Purple", .purple),
        ("Pink", .pink),
        ("Teal", .teal),
        ("Indigo", .indigo),
        ("Yellow", .yellow),
        ("Mint", .mint),
        ("Cyan", .cyan),
        ("Brown", .brown),
        ("Gray", .gray),
        ("Black", .black),

        ("Turquoise", Color(hex: "#1ABC9C")),
        ("Emerald", Color(hex: "#2ECC71")),
        ("Sky Blue", Color(hex: "#3498DB")),
        ("Amethyst", Color(hex: "#9B59B6")),
        ("Coral", Color(hex: "#FF6B6B")),
        ("Lavender", Color(hex: "#6C5CE7")),
        ("Mint Green", Color(hex: "#00B894"))
    ]

    var body: some View {
        VStack(spacing: 16) {

            Text("Accent Color")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

            ScrollView {
                VStack(spacing: 12) {
                    ForEach(colors, id: \.name) { item in
                        Button {
                            selectedColor = item.color
                        } label: {
                            HStack {
                                Circle()
                                    .fill(item.color)
                                    .frame(width: 28, height: 28)

                                Text(item.name)
                                    .foregroundColor(.black)

                                Spacer()

                                if selectedColor == item.color {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.blue)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(14)
                        }
                        .padding(.horizontal)
                    }
                }
            }

            // Apply Theme → Back
            Button {
                dismiss()
            } label: {
                Text("Apply Theme")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(selectedColor)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Theme")
        .navigationBarTitleDisplayMode(.inline)
    }
}
