import SwiftUI

struct CategoryProduct: Identifiable {
    let id = UUID()
    let name: String
    let quantity: Int
    let price: String
    let imageName: String
}
