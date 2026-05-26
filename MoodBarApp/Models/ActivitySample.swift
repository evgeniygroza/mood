import Foundation

struct ActivitySample: Identifiable, Codable {
    let id: UUID
    let timestamp: Date
    let appName: String
    let bundleIdentifier: String?
    let idleSeconds: TimeInterval
    let category: AppCategory
    let durationSeconds: TimeInterval

    init(
        id: UUID = UUID(),
        timestamp: Date,
        appName: String,
        bundleIdentifier: String?,
        idleSeconds: TimeInterval,
        category: AppCategory,
        durationSeconds: TimeInterval
    ) {
        self.id = id
        self.timestamp = timestamp
        self.appName = appName
        self.bundleIdentifier = bundleIdentifier
        self.idleSeconds = idleSeconds
        self.category = category
        self.durationSeconds = durationSeconds
    }

    var isActive: Bool {
        idleSeconds < 300
    }

    var isProductive: Bool {
        isActive && category == .productive
    }
}
