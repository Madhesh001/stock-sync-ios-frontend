import SwiftUI

struct AdminCategoriesView: View {

    struct Category: Identifiable {
        let id = UUID()
        let name: String
        let icon: String
        let count: Int
    }

    let categories: [Category] = [
        Category(name: "Pharmacy", icon: "💊", count: 45),
        Category(name: "Groceries", icon: "🛒", count: 78),
        Category(name: "Electronics", icon: "📱", count: 23),
        Category(name: "Clothing", icon: "👕", count: 56),
        Category(name: "Stationery", icon: "📝", count: 4),
        Category(name: "Hardware", icon: "🔧", count: 12)
    ]

    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // ➕ Add Category Button
                NavigationLink(destination: AdminAddCategoryView()) {
                    Label("Add Category", systemImage: "plus")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }

                // 📦 Categories Grid
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(categories) { category in

                        NavigationLink(destination: categoryDestination(category.name)) {

                            VStack(spacing: 12) {
                                Text(category.icon)
                                    .font(.system(size: 40))

                                Text(category.name)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)

                                Text("\(category.count) Products")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .frame(maxWidth: .infinity, minHeight: 140)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(16)
                            .shadow(color: .black.opacity(0.08), radius: 6, y: 3)
                        }
                    }
                }
            }
            .padding()
        }
        .background(Color(.systemGray6))
        .navigationTitle("Categories")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                BackButton()
            }
        }
    }

    // 🔗 Category → Products Routing
    private func categoryDestination(_ name: String) -> some View {
        switch name {

        case "Stationery":
            return AnyView(
                CategoryProductsView(
                    title: "Stationery Products",
                    products: [
                        .init(name: "A4 Paper Pack", quantity: 150, price: "$12.99", imageName: "stationery1"),
                        .init(name: "Blue Pen Set", quantity: 300, price: "$6.99", imageName: "stationery2")
                    ]
                )
            )

        case "Groceries":
            return AnyView(
                CategoryProductsView(
                    title: "Grocery Products",
                    products: [
                        .init(name: "Organic Apples 1kg", quantity: 200, price: "$4.99", imageName: "grocery1"),
                        .init(name: "Whole Wheat Bread", quantity: 85, price: "$3.49", imageName: "grocery2")
                    ]
                )
            )

        case "Electronics":
            return AnyView(
                CategoryProductsView(
                    title: "Electronics Products",
                    products: [
                        .init(name: "Wireless Mouse", quantity: 25, price: "$29.99", imageName: "electronics1"),
                        .init(name: "USB-C Cable", quantity: 60, price: "$15.99", imageName: "electronics2")
                    ]
                )
            )

        case "Clothing":
            return AnyView(
                CategoryProductsView(
                    title: "Clothing Products",
                    products: [
                        .init(name: "Cotton T-Shirt", quantity: 120, price: "$19.99", imageName: "clothing1"),
                        .init(name: "Denim Jeans", quantity: 45, price: "$49.99", imageName: "clothing2")
                    ]
                )
            )

        case "Hardware":
            return AnyView(
                CategoryProductsView(
                    title: "Hardware Products",
                    products: [
                        .init(name: "Hammer Tool", quantity: 35, price: "$24.99", imageName: "hardware1"),
                        .init(name: "Screwdriver Set", quantity: 50, price: "$18.99", imageName: "hardware2")
                    ]
                )
            )

        default:
            return AnyView(EmptyView())
        }
    }
}

// 🔙 Back Button (MOVED OUT — FIXED)
struct BackButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "chevron.left")
                .font(.system(size: 17, weight: .semibold))
        }
    }
}
