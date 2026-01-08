import SwiftUI

struct ManagerHelpDetailView: View {

    let title: String
    let description: String

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text(title)
                    .font(.title3)
                    .fontWeight(.semibold)

                Text(description)
                    .font(.body)
                    .foregroundColor(.gray)

                Spacer()
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Help")
        .navigationBarTitleDisplayMode(.inline)
    }
}
