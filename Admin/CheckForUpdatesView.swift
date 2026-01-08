import SwiftUI

struct CheckForUpdatesView: View {

    @Environment(\.dismiss) private var dismiss

    // Download state
    @State private var isDownloading = false
    @State private var progress: Double = 0.0
    @State private var showStartedAlert = false

    // App update info
    private let appVersion = "v2.3.0"
    private let updateSize = "148 MB"

    var body: some View {
        VStack(spacing: 24) {

            // 🔄 App Icon / Title
            VStack(spacing: 8) {
                Image(systemName: "arrow.down.circle.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.blue)

                Text("New Update Available")
                    .font(.headline)

                Text("Version \(appVersion)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            // 📄 Update Details
            VStack(alignment: .leading, spacing: 8) {
                Text("What’s New")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text("""
• Performance improvements
• Bug fixes and stability enhancements
• Improved analytics and reports
• Better inventory sync
""")
                .font(.footnote)
                .foregroundColor(.secondary)

                Text("Update Size: \(updateSize)")
                    .font(.footnote)
                    .fontWeight(.medium)
                    .padding(.top, 4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // ⬇️ DOWNLOAD SECTION
            if isDownloading {
                VStack(spacing: 12) {

                    ProgressView(value: progress)
                        .progressViewStyle(.linear)
                        .frame(height: 6)

                    HStack {
                        Text("Downloading…")
                            .font(.footnote)
                            .foregroundColor(.secondary)

                        Spacer()

                        Button("Cancel") {
                            cancelDownload()
                        }
                        .font(.footnote)
                        .foregroundColor(.red)
                    }
                }
            }

            Spacer()

            // 🔘 ACTION BUTTONS
            if !isDownloading {
                Button("Install Update") {
                    startDownload()
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(14)
            }

            Button("Not Now") {
                // ✅ Acts like back button
                dismiss()
            }
            .foregroundColor(.secondary)
        }
        .padding()
        .navigationTitle("Check for Updates")
        .navigationBarTitleDisplayMode(.inline)

        // ✅ iOS-style confirmation
        .alert("Download Started", isPresented: $showStartedAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("The update is now downloading in the background.")
        }
    }

    // MARK: - Download Logic (UI Simulation)
    private func startDownload() {
        isDownloading = true
        showStartedAlert = true
        progress = 0

        Timer.scheduledTimer(withTimeInterval: 0.3, repeats: true) { timer in
            progress += 0.05
            if progress >= 1.0 {
                timer.invalidate()
            }
        }
    }

    private func cancelDownload() {
        isDownloading = false
        progress = 0
    }
}
