import SwiftUI

struct Product: Identifiable {
    let id = UUID()
    let name: String
    let sku: String
    let category: String
    let quantity: Int
    let costPrice: Double
    let sellingPrice: Double
}
