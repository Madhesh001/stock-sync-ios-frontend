import SwiftUI

struct AdminAnalyticsView: View {

    enum Period: String, CaseIterable {
        case today = "Today"
        case week = "Week"
        case month = "Month"
    }

    @State private var selectedPeriod: Period = .month

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // 🔹 HEADER
                Text("Sales Analytics")
                    .font(.title2)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // 🔹 PERIOD SWITCH
                HStack(spacing: 10) {
                    ForEach(Period.allCases, id: \.self) { period in
                        Button {
                            selectedPeriod = period
                        } label: {
                            Text(period.rawValue)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(
                                    selectedPeriod == period
                                    ? Color.blue
                                    : Color(.systemGray6)
                                )
                                .foregroundColor(
                                    selectedPeriod == period
                                    ? .white
                                    : .black
                                )
                                .cornerRadius(10)
                        }
                    }
                }

                // 🔹 SUMMARY CARDS
                HStack(spacing: 12) {

                    analyticsCard(
                        title: "Total Sales Orders",
                        value: ordersValue
                    )

                    analyticsCard(
                        title: "Total Sales Amount",
                        value: amountValue,
                        highlight: true
                    )
                }

                // 🔹 SALES TREND
                VStack(alignment: .leading, spacing: 12) {
                    Text("Sales Trend")
                        .font(.headline)

                    HStack(alignment: .bottom, spacing: 12) {
                        ForEach(chartValues.indices, id: \.self) { index in
                            VStack {
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(Color.blue)
                                    .frame(
                                        width: 22,
                                        height: chartValues[index]
                                    )

                                Text(chartLabels[index])
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.05), radius: 6)

                // 🔹 TOP PRODUCT
                VStack(alignment: .leading, spacing: 12) {
                    Text("Top Product")
                        .font(.headline)

                    HStack(spacing: 12) {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color(.systemGray6))
                            .frame(width: 44, height: 44)
                            .overlay(
                                Image(systemName: "cube.box")
                                    .foregroundColor(.gray)
                            )

                        VStack(alignment: .leading) {
                            Text(topProductName)
                                .fontWeight(.semibold)

                            Text("\(topProductUnits) units sold")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }

                        Spacer()
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.05), radius: 6)

            }
            .padding()
        }
        .background(Color(.systemGray6))
        .navigationTitle("Analytics")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Dynamic Data (matches your images)

    private var ordersValue: String {
        switch selectedPeriod {
        case .today: return "156"
        case .week: return "892"
        case .month: return "3248"
        }
    }

    private var amountValue: String {
        switch selectedPeriod {
        case .today: return "₹45.2K"
        case .week: return "₹2.8L"
        case .month: return "₹12.4L"
        }
    }

    private var chartValues: [CGFloat] {
        switch selectedPeriod {
        case .today:
            return [60, 120, 80, 160, 110, 140, 180]
        case .week:
            return [90, 130, 80, 160, 120, 170, 140]
        case .month:
            return [100, 130, 120, 160, 150, 180, 200]
        }
    }

    private var chartLabels: [String] {
        switch selectedPeriod {
        case .today:
            return ["6am", "9am", "12pm", "3pm", "6pm", "9pm", "Now"]
        case .week:
            return ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        case .month:
            return ["W1", "W2", "W3", "W4", "", "", ""]
        }
    }

    private var topProductName: String {
        switch selectedPeriod {
        case .today: return "Paracetamol 500mg"
        case .week: return "Vitamin C Tablets"
        case .month: return "Hand Sanitizer"
        }
    }

    private var topProductUnits: String {
        switch selectedPeriod {
        case .today: return "248"
        case .week: return "1456"
        case .month: return "5680"
        }
    }

    // MARK: - Reusable Card

    private func analyticsCard(
        title: String,
        value: String,
        highlight: Bool = false
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(highlight ? .blue : .black)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 6)
    }
}
