import AppKit
import Combine

final class ActivityMonitor: ObservableObject {
    @Published private(set) var currentMood: Mood = .neutral
    @Published private(set) var currentAppName: String = "Unknown"
    @Published private(set) var currentCategory: AppCategory = .unknown
    @Published private(set) var idleSeconds: TimeInterval = 0
    @Published private(set) var todayStats: DailyStats = DailyStats()

    private var timer: Timer?
    private var storage: StorageService?
    private var classifier: AppClassifier?
    private var moodEngine: MoodEngine?

    private let sampleInterval: TimeInterval = 60

    func configure(
        storage: StorageService,
        classifier: AppClassifier,
        moodEngine: MoodEngine
    ) {
        self.storage = storage
        self.classifier = classifier
        self.moodEngine = moodEngine
        self.todayStats = storage.calculateTodayStats()
    }

    func start() {
        stop()

        collectSample()

        timer = Timer.scheduledTimer(
            withTimeInterval: sampleInterval,
            repeats: true
        ) { [weak self] _ in
            self?.collectSample()
        }
    }

    func stop() {
        timer?.invalidate()
        timer = nil
    }

    private func collectSample() {
        let app = NSWorkspace.shared.frontmostApplication
        let appName = app?.localizedName ?? "Unknown"
        let bundleId = app?.bundleIdentifier

        let idle = CGEventSource.secondsSinceLastEventType(
            .combinedSessionState,
            eventType: CGEventType(rawValue: UInt32.max)!
        )

        let category = classifier?.classify(
            appName: appName,
            bundleIdentifier: bundleId
        ) ?? .unknown

        let sample = ActivitySample(
            timestamp: Date(),
            appName: appName,
            bundleIdentifier: bundleId,
            idleSeconds: idle,
            category: category,
            durationSeconds: sampleInterval
        )

        storage?.appendSample(sample)

        let stats = storage?.calculateTodayStats() ?? DailyStats()
        let mood = moodEngine?.mood(
            stats: stats,
            currentIdleSeconds: idle,
            currentAppCategory: category
        ) ?? .neutral

        DispatchQueue.main.async {
            self.currentAppName = appName
            self.currentCategory = category
            self.idleSeconds = idle
            self.todayStats = stats
            self.currentMood = mood
        }
    }
}
