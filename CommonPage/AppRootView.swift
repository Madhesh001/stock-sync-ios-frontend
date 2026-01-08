import SwiftUI

struct AppRootView: View {

    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {

            // Entry screen
            RootView(path: $path)

            .navigationDestination(for: RootManager.self) { route in
                switch route {

                // MARK: - Login
                case .adminlogin:
                    AdminLoginView(path: $path)

                case .userlogin:
                    UserLoginView(path: $path)

                // MARK: - Forgot Password
                case .managerForgotPassword:
                    ManagerForgotPasswordView(path: $path)

                case .staffForgotPassword:
                    StaffForgotPasswordView(path: $path)

                // MARK: - Dashboards
                case .adminDashboard:
                    AdminDashboardContainerView(path: $path)

                case .managerDashboard:
                    ManagerDashboardContainerView(path: $path)

                case .staffDashboard:
                    StaffDashboardContainerView(path: $path)



                // MARK: - Admin Profile Pages
                case .personalInfo:
                    PersonalInfoView()

                case .changePassword:
                    ChangePasswordView()

                case .helpFAQ:
                    HelpFAQView()

                case .theme:
                    ThemeCustomizationView()
                        .environmentObject(ThemeManager())

                case .feedback:
                    FeedbackRatingView()

                case .terms:
                    TermsConditionsView()

                case .updates:
                    CheckForUpdatesView()
                    
                    
                    // MARK: - SELL PRODUCT

                

    

                    // MARK: - ADD PRODUCT
                    case .addProduct:
                        StaffAddProductView(path: $path)

                    case .addScan:
                    StaffAddProductScannerView(path: $path)

                    case .addManual:
                    StaffAddProductFormView(skuFromScan:nil, path: $path)

                    // MARK: - VIEW PRODUCT
                    case .viewProduct:
                        StaffProductsView(path: $path)
                    
                case .sellProduct:
                    StaffSellProductView(path: $path)

                case .sellScan:
                    StaffBarcodeScannerView(path: $path)

                case .sellManual:
                    StaffEnterProductCodeView(path: $path)

                case let .sellReview(name, sku, price, stock, qty):
                    StaffReviewProductView(
                        path: $path,
                        productName: name,
                        sku: sku,
                        price: price,
                        currentStock: stock,
                        quantity: qty
                    )
                    
                case .salesAnalytics:
                    ManagerSalesAnalyticsView()

                    // MARK: - ADMIN PRODUCT FLOW

                    case .adminProducts:
                        AdminProductsView(path: $path)

    


                case .adminLowStock:
                    AdminLowStockView()

                case .adminOutOfStock:
                    AdminOutOfStockView()

                case .adminCategories:
                    AdminCategoriesView()
                    // ADMIN PRODUCT FLOW
                    case .adminAddProduct:
                    AdminAddProductView(path: $path)
                   
                case .aiInsights:
                    AIRecommendationsView()
                case .usersList:
                    AdminUsersListView(path: $path)

                case .addUser:
                    AdminAddUserView()

                case .userDetails(let user):
                    AdminUserDetailsView(user: user)

                case .users:
                    AdminUserDetailsView(
                        user: UserModel(
                            initials: "JD",
                            name: "John Doe",
                            email: "john@example.com",
                            phone: "9876543210",
                            role: "Staff",
                            salary: "₹15,000",
                            note: "Demo user",
                            avatarColor: .blue
                        )
                    )


                case .backupRestore:
                    CloudBackupRestoreView()


                case .notifications:
                    NotificationsView()


                case .adminScanProduct:
                    AdminScanProductView(path: $path)


                    case .adminReviewProduct:
                    AdminReviewProductView(path: $path)


                    case .adminProductDetails:
                        AdminProductDetailsView()



                default:
                    EmptyView()
                }
            }
        }
    }
}
