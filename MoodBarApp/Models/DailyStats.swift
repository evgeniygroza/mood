import Foundation

struct DailyStats: Codable {
    var date: Date
    var activeSeconds: TimeInterval
    var productiveSeconds: TimeInterval
    var distractingSeconds: TimeInterval
    var idleSeconds: TimeInterval
    var appSwitches: Int
    var samplesCount: Int

    init(
        date: Date = Date(),
        activeSeconds: TimeInterval = 0,
        productiveSeconds: TimeInterval = 0,
        distractingSeconds: TimeInterval = 0,
        idleSeconds: TimeInterval = 0,
        appSwitches: Int = 0,
        samplesCount: Int = 0
    ) {
        self.date = date
        self.activeSeconds = activeSeconds
        self.productiveSeconds = productiveSeconds
        self.distractingSeconds = distractingSeconds
        self.idleSeconds = idleSeconds
        self.appSwitches = appSwitches
        self.samplesCount = samplesCount
    }

    var productiveHours: Double {
        productiveSeconds / 3600
    }

    var activeHours: Double {
        activeSeconds / 3600
    }

    var distractingHours: Double {
        distractingSeconds / 3600
    }

    var idleHours: Double {
        idleSeconds / 3600
    }
}
