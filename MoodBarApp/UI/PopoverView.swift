import SwiftUI

struct PopoverView: View {
    @EnvironmentObject private var activityMonitor: ActivityMonitor

    var body: some View {
        VStack(spacing: 22) {
            header

            VStack(spacing: 12) {
                StatsRowView(
                    title: "Productive",
                    value: formatDuration(activityMonitor.todayStats.productiveSeconds)
                )

                StatsRowView(
                    title: "Active",
                    value: formatDuration(activityMonitor.todayStats.activeSeconds)
                )

                StatsRowView(
                    title: "Distracting",
                    value: formatDuration(activityMonitor.todayStats.distractingSeconds)
                )

                StatsRowView(
                    title: "Idle",
                    value: formatDuration(activityMonitor.todayStats.idleSeconds)
                )

                StatsRowView(
                    title: "App switches",
                    value: "\(activityMonitor.todayStats.appSwitches)"
                )
            }

            Divider()

            HStack {
                Spacer()

                Button("Quit") {
                    NSApp.terminate(nil)
                }
            }

            Text("by evgeniygroza")
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .center)
        }
        .padding(28)
        .frame(width: 320)
    }

    private var header: some View {
        VStack(spacing: 6) {
            Text(activityMonitor.currentMood.title)
                .font(.title2)
                .fontWeight(.semibold)

            Text("Today’s productivity mood")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    private func formatDuration(_ seconds: TimeInterval) -> String {
        let totalMinutes = Int(seconds / 60)
        let hours = totalMinutes / 60
        let minutes = totalMinutes % 60

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        }

        return "\(minutes)m"
    }
}
