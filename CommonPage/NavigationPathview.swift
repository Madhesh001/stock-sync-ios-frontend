import SwiftUI

enum RootManager: Hashable {

    // MARK: - Entry
    case splash
    case welcome

    // MARK: - Login
    case adminlogin
    case userlogin

    // MARK: - Forgot Password
    case managerForgotPassword
    case staffForgotPassword

    // MARK: - Dashboards
    case adminDashboard
    case managerDashboard
    case staffDashboard
    case adminProducts
    case adminLowStock
    case adminOutOfStock
    case adminCategories
    // Admin product flow
    case adminAddProduct
    case adminScanProduct
    case adminReviewProduct
    case adminProductDetails
    case notifications
    // MARK: - Admin Extra Pages
    case aiInsights
    case users
    case backupRestore
    case usersList
    case addUser
    case userDetails(UserModel)

    // MARK: - Admin Profile
    case personalInfo
    case changePassword
    case helpFAQ
    case theme
    case feedback
    case terms
    case updates
    
    
    case salesAnalytics

    
    // MARK: - Staff / Manager / Admin Product Flow
    case sellProduct
    case sellScan
    case sellManual
    case sellReview(
        productName: String,
        sku: String,
        price: Double,
        currentStock: Int,
        quantity: Int
    )


    case addProduct
    case addScan
    case addManual

    case viewProduct


    // 🔔 If later you add more pages, add ONLY cases here
}
