import SwiftUI

struct ManagerSalesAnalyticsView: View {

    enum Period {
        case today, week, month
    }

    @State private var selectedPeriod: Period = .week

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // 🔘 PERIOD SELECTOR
                HStack(spacing: 12) {
                    periodButton(title: "Today", period: .today)
                    periodButton(title: "Week", period: .week)
                    periodButton(title: "Month", period: .month)
                }
                .padding(.horizontal)

                // 📊 SUMMARY CARDS
                HStack(spacing: 12) {

                    summaryCard(
                        title: "Total Sales Orders",
                        value: ordersText
                    )

                    summaryCard(
                        title: "Total Sales Amount",
                        value: amountText,
                        highlight: true
                    )
                }
                .padding(.horizontal)

                // 📈 SALES TREND
                VStack(alignment: .leading, spacing: 12) {
                    Text("Sales Trend")
                        .font(.headline)

                    salesChart
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .padding(.horizontal)

                // 🏆 TOP PRODUCT
                VStack(alignment: .leading, spacing: 12) {
                    Text("Top Product")
                        .font(.headline)

                    HStack(spacing: 12) {
                        Image(systemName: "cube.box")
                            .frame(width: 44, height: 44)
                            .background(Color.gray.opacity(0.15))
                            .cornerRadius(10)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(topProductName)
                                .fontWeight(.semibold)

                            Text(topProductSub)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }

                        Spacer()
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .padding(.horizontal)
            }
            .padding(.top)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Sales Analytics")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Period Button
    private func periodButton(title: String, period: Period) -> some View {
        Button {
            selectedPeriod = period
        } label: {
            Text(title)
                .font(.subheadline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(selectedPeriod == period ? Color.blue : Color.gray.opacity(0.15))
                .foregroundColor(selectedPeriod == period ? .white : .black)
                .cornerRadius(10)
        }
    }

    // MARK: - Summary Card
    private func summaryCard(title: String, value: String, highlight: Bool = false) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(highlight ? .blue : .black)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white)
        .cornerRadius(16)
    }

    // MARK: - Chart
    private var salesChart: some View {
        HStack(alignment: .bottom, spacing: 12) {
            ForEach(chartValues, id: \.self) { value in
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color.blue)
                    .frame(width: 24, height: value)
            }
        }
        .frame(height: 160)
    }

    // MARK: - DATA (STATIC UI DATA)

    private var ordersText: String {
        switch selectedPeriod {
        case .today: return "156"
        case .week: return "892"
        case .month: return "3248"
        }
    }

    private var amountText: String {
        switch selectedPeriod {
        case .today: return "₹ 45.2K"
        case .week: return "₹ 2.8L"
        case .month: return "₹ 12.4L"
        }
    }

    private var topProductName: String {
        switch selectedPeriod {
        case .today: return "Paracetamol 500mg"
        case .week: return "Vitamin C Tablets"
        case .month: return "Hand Sanitizer"
        }
    }

    private var topProductSub: String {
        switch selectedPeriod {
        case .today: return "248 units sold"
        case .week: return "1456 units sold"
        case .month: return "5680 units sold"
        }
    }

    private var chartValues: [CGFloat] {
        switch selectedPeriod {
        case .today:
            return [40, 70, 50, 90, 60, 80, 110]
        case .week:
            return [60, 90, 70, 120, 95, 130, 110]
        case .month:
            return [50, 70, 90, 80]
        }
    }
}
