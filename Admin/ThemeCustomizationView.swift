import SwiftUI

struct ThemeCustomizationView: View {

    @EnvironmentObject var themeManager: ThemeManager

    private let columns = [
        GridItem(.adaptive(minimum: 44), spacing: 16)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                Text("Accent Color")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(AccentTheme.allCases, id: \.self) { theme in
                        accentCircle(
                            themeManager.color(for: theme),
                            theme: theme
                        )
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Theme Customization")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Accent Color Circle
    private func accentCircle(_ color: Color, theme: AccentTheme) -> some View {
        Circle()
            .fill(color)
            .frame(width: 38, height: 38)
            .overlay(
                Circle()
                    .stroke(
                        themeManager.accentTheme == theme
                            ? Color.primary
                            : Color.clear,
                        lineWidth: 2
                    )
            )
            .contentShape(Circle())
            .onTapGesture {
                themeManager.accentTheme = theme
            }
    }
}
