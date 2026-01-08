import SwiftUI

struct FeedbackRatingView: View {

    @State private var rating: Int = 0
    @State private var feedbackText: String = ""

    // ✅ ADD THIS
    @State private var showSuccessAlert = false

    var body: some View {
        VStack(spacing: 20) {

            Text("Rate Your Experience")
                .font(.headline)

            HStack(spacing: 8) {
                ForEach(1...5, id: \.self) { index in
                    Image(systemName: index <= rating ? "star.fill" : "star")
                        .foregroundColor(.yellow)
                        .onTapGesture {
                            rating = index
                        }
                }
            }

            TextEditor(text: $feedbackText)
                .frame(height: 120)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.3))
                )

            Button("Submit Feedback") {
                // ❌ No backend logic changed
                // ✅ Just show success message
                showSuccessAlert = true
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(14)

            Spacer()
        }
        .padding()
        .navigationTitle("Feedback & Rating")
        .navigationBarTitleDisplayMode(.inline)

        // ✅ SUCCESS MESSAGE (iOS STYLE)
        .alert("Thank You", isPresented: $showSuccessAlert) {
            Button("OK", role: .cancel) {
                // Optional: clear form
                feedbackText = ""
                rating = 0
            }
        } message: {
            Text("Feedback submitted successfully")
        }
    }
}
