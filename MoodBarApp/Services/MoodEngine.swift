import Foundation

final class MoodEngine {
    var dailyGoalSeconds: TimeInterval = 6 * 60 * 60

    func mood(
        stats: DailyStats,
        currentIdleSeconds: TimeInterval,
        currentAppCategory: AppCategory
    ) -> Mood {
        let workMinutes = stats.productiveSeconds / 60.0

        if workMinutes < 30 {
            return .annoyed
        } else if workMinutes < 45 {
            return .nervous
        } else if workMinutes < 60 {
            return .dizzy
        } else if workMinutes < 80 {
            return .confused
        } else if workMinutes < 100 {
            return .sleepy
        } else if workMinutes < 150 {
            return .bored
        } else {
            return .happy
        }
    }
}
