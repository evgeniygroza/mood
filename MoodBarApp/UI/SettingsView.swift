import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var activityMonitor: ActivityMonitor

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("MoodBar Settings")
                .font(.largeTitle)
                .fontWeight(.bold)

            VStack(alignment: .leading, spacing: 8) {
                Text("Permissions")
                    .font(.headline)

                Text("MoodBar may need Accessibility permission to read user activity reliably.")
                    .foregroundStyle(.secondary)

                HStack {
                    Text("Accessibility:")
                    Spacer()
                    Text(PermissionService.isAccessibilityPermissionGranted() ? "Granted" : "Not granted")
                        .fontWeight(.semibold)
                }

                Button("Open Accessibility Settings") {
                    PermissionService.openAccessibilitySettings()
                }
            }

            Divider()

            VStack(alignment: .leading, spacing: 8) {
                Text("Current Status")
                    .font(.headline)

                Text("Mood: \(activityMonitor.currentMood.title)")
                Text("Current App: \(activityMonitor.currentAppName)")
                Text("Category: \(activityMonitor.currentCategory.rawValue)")
                Text("Work Time Today: \(formatDuration(activityMonitor.todayStats.productiveSeconds))")
                Text("Active Time Today: \(formatDuration(activityMonitor.todayStats.activeSeconds))")
                Text("Idle Time Today: \(formatDuration(activityMonitor.todayStats.idleSeconds))")
            }

            Spacer()
        }
        .padding(24)
        .frame(width: 460, height: 360)
    }

    private func formatDuration(_ seconds: TimeInterval) -> String {
        let totalMinutes = Int(seconds / 60)
        let hours = totalMinutes / 60
        let minutes = totalMinutes % 60
        return "\(hours)h \(minutes)m"
    }
}
