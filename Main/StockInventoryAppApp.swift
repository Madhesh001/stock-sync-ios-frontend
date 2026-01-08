import SwiftUI

@main
struct StockInventoryAppApp: App {

    @StateObject private var appState = AppState()
    @StateObject private var themeManager = ThemeManager()

    var body: some Scene {
        WindowGroup {
            AppRootView()
                .environmentObject(appState)
                .environmentObject(themeManager)
                .tint(themeManager.accentColor)
        }
    }
}
