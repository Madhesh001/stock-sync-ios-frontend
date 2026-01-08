import SwiftUI

struct AIRecommendationsView: View {

    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 0) {

            // 🔝 Top Bar
            HStack {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.black)
                }

                Text("AI Recommendations")
                    .font(.headline)
                    .padding(.leading, 8)

                Spacer()
            }
            .padding()
            .background(Color.white)

            ScrollView {
                VStack(spacing: 16) {

                    recommendationCard(
                        icon: "cube.box",
                        title: "Restock Vitamin D Capsules",
                        subtitle: "Stock running low. Consider ordering 200 units."
                    )

                    recommendationCard(
                        icon: "arrow.down.right",
                        title: "Slow Moving: Hand Soap",
                        subtitle: "Sales decreased 40% this month. Consider discount."
                    )

                    recommendationCard(
                        icon: "chart.line.uptrend.xyaxis",
                        title: "High Demand: Paracetamol",
                        subtitle: "Sales increased 60%. Stock up for next week."
                    )
                }
                .padding()
            }

            Spacer()
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarBackButtonHidden(true)
    }

    // 🔹 Card UI (MATCHES IMAGE)
    private func recommendationCard(
        icon: String,
        title: String,
        subtitle: String
    ) -> some View {

        VStack(alignment: .leading, spacing: 10) {

            HStack(alignment: .top, spacing: 10) {
                Image(systemName: icon)
                    .foregroundColor(.blue)
                    .padding(.top, 2)

                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }

            Text(subtitle)
                .font(.caption)
                .foregroundColor(.gray)

            
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(14)
    }
}
