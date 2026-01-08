import SwiftUI

struct UserModel: Identifiable, Hashable {

    let id = UUID()              // ✅ Needed for Hashable + Identifiable

    let initials: String
    let name: String
    let email: String
    let phone: String
    let role: String
    let salary: String?
    let note: String
    let avatarColor: Color

    // ✅ Custom Hashable because Color is not Hashable
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
        hasher.combine(name)
        hasher.combine(email)
        hasher.combine(role)
    }

    static func == (lhs: UserModel, rhs: UserModel) -> Bool {
        lhs.id == rhs.id
    }
}
