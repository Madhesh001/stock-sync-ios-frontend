import SwiftUI

struct AdjustStockView: View {

    @Environment(\.dismiss) private var dismiss

    let currentQuantity: Int

    @State private var newQuantity: String = ""
    @State private var selectedReason: String = ""
    @State private var showSuccessAlert = false

    let reasons = [
        "Damaged",
        "Expired",
        "Stock Count Correction",
        "Manual Adjustment"
    ]

    var body: some View {
        ZStack {

            // 🔲 Dim background
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    dismiss()
                }

            // 📦 Card
            VStack(spacing: 20) {

                // Header
                HStack {
                    Text("Adjust Stock")
                        .font(.headline)

                    Spacer()

                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundColor(.gray)
                    }
                }

                // Current Quantity
                VStack(alignment: .leading, spacing: 6) {
                    Text("Current Quantity")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text("\(currentQuantity)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                }

                // New Quantity
                VStack(alignment: .leading, spacing: 6) {
                    Text("New Quantity")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    TextField("Enter new quantity", text: $newQuantity)
                        .keyboardType(.numberPad)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.2))
                        )
                }

                // Reason
                VStack(alignment: .leading, spacing: 6) {
                    Text("Reason")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Menu {
                        ForEach(reasons, id: \.self) { reason in
                            Button(reason) {
                                selectedReason = reason
                            }
                        }
                    } label: {
                        HStack {
                            Text(selectedReason.isEmpty ? "Select reason" : selectedReason)
                                .foregroundColor(
                                    selectedReason.isEmpty ? .gray : .primary
                                )
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.2))
                        )
                    }
                }

                // Buttons
                HStack(spacing: 12) {

                    Button("Cancel") {
                        dismiss()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.gray.opacity(0.15))
                    .cornerRadius(12)

                    Button("Save") {
                        // 👉 Later: API / DB save
                        showSuccessAlert = true
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(20)
            .padding(.horizontal, 24)
        }

        // ✅ Save + Back behavior
        .alert("Stock Updated", isPresented: $showSuccessAlert) {
            Button("OK") {
                dismiss()
            }
        } message: {
            Text("Stock quantity has been updated successfully.")
        }
    }
}
