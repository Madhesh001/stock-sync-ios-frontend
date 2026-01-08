//
//  ManagerTabView.swift
//  StockInventoryApp
//
//  Created by SAIL L1 on 06/01/26.
//


import SwiftUI

struct ManagerTabView: View {

    @Binding var path: NavigationPath
    @State private var selectedTab: Tab = .home

    enum Tab {
        case home
        case profile
    }

    var body: some View {
        VStack(spacing: 0) {

            // 🔹 MAIN CONTENT
            Group {
                switch selectedTab {

                case .home:
                    ManagerDashboardView(path: $path)

                case .profile:
                    ManagerProfileView(path: $path)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            Divider()

            // 🔹 TAB BAR
            HStack {
                tabButton(.home, "house", "Home")
                tabButton(.profile, "person", "Profile")
            }
            .padding(.vertical, 10)
            .background(Color.white)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }

    private func tabButton(_ tab: Tab, _ icon: String, _ title: String) -> some View {
        Button {
            selectedTab = tab
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                Text(title)
                    .font(.caption)
            }
            .foregroundColor(selectedTab == tab ? .blue : .gray)
            .frame(maxWidth: .infinity)
        }
    }
}
