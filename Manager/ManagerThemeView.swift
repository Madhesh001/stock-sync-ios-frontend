import SwiftUI

struct ManagerThemeView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var selectedColor: Color = .blue

    // Accent colors with NAMES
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
        ("Dark Slate", Color(hex: "#34495E")),
        ("Green Sea", Color(hex: "#16A085")),
        ("Nephritis", Color(hex: "#27AE60")),
        ("Belize Blue", Color(hex: "#2980B9")),
        ("Wisteria", Color(hex: "#8E44AD")),
        ("Midnight Blue", Color(hex: "#2C3E50")),
        ("Sunflower", Color(hex: "#F39C12")),
        ("Pumpkin", Color(hex: "#D35400")),
        ("Alizarin", Color(hex: "#C0392B")),
        ("Concrete", Color(hex: "#7F8C8D")),
        ("Coral", Color(hex: "#FF6B6B")),
        ("Lavender", Color(hex: "#6C5CE7")),
        ("Aqua", Color(hex: "#00CEC9")),
        ("Peach", Color(hex: "#FAB1A0")),
        ("Terracotta", Color(hex: "#E17055")),
        ("Ocean Blue", Color(hex: "#0984E3")),
        ("Mint Green", Color(hex: "#00B894")),
        ("Slate Gray", Color(hex: "#636E72")),
        ("Soft Purple", Color(hex: "#A29BFE")),
        ("Rose Pink", Color(hex: "#FD79A8")),
        ("Hot Pink", Color(hex: "#E84393")),
        ("Charcoal", Color(hex: "#2D3436")),
        ("Seafoam", Color(hex: "#55EFC4")),
        ("Ice Blue", Color(hex: "#81ECEC")),
        ("Light Blue", Color(hex: "#74B9FF")),
        ("Cream", Color(hex: "#FFEAA7"))
    ]

    var body: some View {
        VStack(spacing: 20) {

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
                                    .frame(width: 30, height: 30)

                                Text(item.name)
                                    .foregroundColor(.black)

                                Spacer()

                                if selectedColor == item.color {
                                    Image(systemName: "checkmark.circle.fill")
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

            // ✅ Apply Theme = Back button
            Button {
                dismiss()   // goes to previous page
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
        .navigationTitle("Theme Customization")
        .navigationBarTitleDisplayMode(.inline)
    }
}
