import SwiftUI

struct CloudBackupRestoreView: View {

    @State private var autoBackupEnabled = true
    @State private var showBackupAlert = false
    @State private var showRestoreAlert = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // 🔹 Last Backup Card
                VStack(spacing: 14) {

                    HStack(spacing: 12) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                            .font(.system(size: 28))

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Last Backup")
                                .font(.headline)
                            Text("Today at 3:45 PM")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }

                        Spacer()
                    }

                    Divider()

                    HStack {
                        statItem(title: "Products", value: "248")
                        Spacer()
                        statItem(title: "Orders", value: "892")
                        Spacer()
                        statItem(title: "Users", value: "3")
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)

                // 🔹 Auto Backup
                HStack {
                    HStack(spacing: 12) {
                        Image(systemName: "clock.fill")
                            .foregroundColor(.blue)

                        VStack(alignment: .leading, spacing: 2) {
                            Text("Auto Backup")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            Text("Daily at 3:00 AM")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    Spacer()

                    Toggle("", isOn: $autoBackupEnabled)
                        .labelsHidden()
                }
                .padding()
                .background(Color.white)
                .cornerRadius(16)

                // 🔹 Backup Now
                Button {
                    showBackupAlert = true
                } label: {
                    Label("Backup Now", systemImage: "arrow.up.circle")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }

                // 🔹 Restore from Backup
                Button {
                    showRestoreAlert = true
                } label: {
                    Label("Restore from Backup", systemImage: "arrow.down.circle")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .foregroundColor(.blue)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.blue.opacity(0.3))
                        )
                }

                // 🔹 Info Box
                VStack(alignment: .leading, spacing: 8) {
                    Text("Cloud Storage")
                        .font(.subheadline)
                        .fontWeight(.semibold)

                    Text(
                        "Your data is securely encrypted and stored in the cloud. You can restore your data anytime from any device."
                    )
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
                .padding()
                .background(Color.blue.opacity(0.08))
                .cornerRadius(14)

                // 🔹 Recent Backups
                VStack(alignment: .leading, spacing: 12) {
                    Text("Recent Backups")
                        .font(.headline)

                    backupRow(time: "Today, 3:45 PM", size: "2.4 MB")
                    backupRow(time: "Yesterday, 3:00 AM", size: "2.3 MB")
                    backupRow(time: "2 days ago, 3:00 AM", size: "2.2 MB")
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                        Text("Back")
                    }
                }
            }
        }


        // ✅ Alerts
        .alert("Backup Started", isPresented: $showBackupAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Your data backup has started successfully.")
        }

        .alert("Restore Data", isPresented: $showRestoreAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Restore", role: .destructive) { }
        } message: {
            Text("This will replace current data with backup data.")
        }
    }

    // MARK: - Components

    private func statItem(title: String, value: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.headline)
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }

    private func backupRow(time: String, size: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: "icloud.fill")
                .foregroundColor(.green)

            VStack(alignment: .leading, spacing: 2) {
                Text(time)
                    .font(.subheadline)
                Text(size)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "checkmark.circle.fill")
                .foregroundColor(.green)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
    }
}
