import SwiftUI

struct AdminOutOfStockView: View {

    let items = [
        ("Aspirin 100mg", "MED-015", "Pharmacy"),
        ("Bandages (Box)", "HYG-008", "Healthcare"),
        ("Thermometer Digital", "DEV-003", "Medical Devices")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // 🔴 Alert banner
                Text("Create purchase orders to restock these items.")
                    .foregroundColor(.red)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(12)

                ForEach(items, id: \.0) { item in
                    HStack(spacing: 12) {

                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.red)
                            .font(.title2)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.0)
                                .fontWeight(.semibold)

                            Text("\(item.1) • \(item.2)")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }

                        Spacer()

                        Text("OUT")
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 6)
                }
            }
            .padding()
        }
        .background(Color(.systemGray6))
        .navigationTitle("Out of Stock")
        .navigationBarTitleDisplayMode(.inline)
    }
}
