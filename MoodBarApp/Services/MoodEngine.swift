import Foundation

final class MoodEngine {
    var dailyGoalSeconds: TimeInterval = 6 * 60 * 60

    func mood(
        stats: DailyStats,
        currentIdleSeconds: TimeInterval,
        currentAppCategory: AppCategory
    ) -> Mood {
        if currentIdleSeconds >= 30 * 60 {
            return .sleepy
        }

        if currentIdleSeconds >= 10 * 60 {
            return .bored
        }

        if stats.appSwitches >= 80 {
            return .nervous
        }

        if currentAppCategory == .distracting && stats.productiveSeconds < dailyGoalSeconds * 0.5 {
            return .annoyed
        }

        let progress = stats.productiveSeconds / dailyGoalSeconds

        switch progress {
        case 1.1...:
            return .proud
        case 0.8..<1.1:
            return .happy
        case 0.5..<0.8:
            return .neutral
        case 0.25..<0.5:
            return .confused
        default:
            return .annoyed
        }
    }
}
