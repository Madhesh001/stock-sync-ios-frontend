import SwiftUI   // ✅ REQUIRED

struct ProductRow: View {

    let name: String
    let code: String
    let category: String
    let qty: Int

    var body: some View {
        HStack(spacing: 12) {

            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray5))
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: "cube.box")
                        .foregroundColor(.gray)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .fontWeight(.semibold)

                Text("\(code) • \(category)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            // ✅ FIXED LINE
            Text("Qty: \(qty)")
                .font(.caption)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(20)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 4)
    }
}
