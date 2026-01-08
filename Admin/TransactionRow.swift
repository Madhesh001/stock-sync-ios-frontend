import SwiftUI

struct TransactionRow: View {

    let name: String
    let time: String
    let qty: String

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .fontWeight(.medium)

                Text(time)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Text(qty)
                .fontWeight(.semibold)
                .foregroundColor(.red)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
    }
}
