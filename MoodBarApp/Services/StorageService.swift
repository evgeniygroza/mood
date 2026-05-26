import Foundation

final class StorageService {
    private let fileName = "activity_samples.json"
    private let queue = DispatchQueue(label: "MoodBar.StorageService")

    private var fileURL: URL {
        let directory = FileManager.default.urls(
            for: .applicationSupportDirectory,
            in: .userDomainMask
        )[0]
        .appendingPathComponent("MoodBar", isDirectory: true)

        if !FileManager.default.fileExists(atPath: directory.path) {
            try? FileManager.default.createDirectory(
                at: directory,
                withIntermediateDirectories: true
            )
        }

        return directory.appendingPathComponent(fileName)
    }

    private func loadSamplesUnsafe() -> [ActivitySample] {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return []
        }

        do {
            let data = try Data(contentsOf: fileURL)
            return try JSONDecoder().decode([ActivitySample].self, from: data)
        } catch {
            print("Storage load error:", error)
            return []
        }
    }

    func loadSamples() -> [ActivitySample] {
        queue.sync {
            loadSamplesUnsafe()
        }
    }

    func appendSample(_ sample: ActivitySample) {
        queue.async {
            var samples = self.loadSamplesUnsafe()
            samples.append(sample)

            let thirtyDaysAgo = Calendar.current.date(
                byAdding: .day,
                value: -30,
                to: Date()
            ) ?? Date()

            samples = samples.filter { $0.timestamp >= thirtyDaysAgo }

            do {
                let encoder = JSONEncoder()
                encoder.outputFormatting = [.prettyPrinted]
                let data = try encoder.encode(samples)
                try data.write(to: self.fileURL, options: .atomic)
            } catch {
                print("Storage save error:", error)
            }
        }
    }

    func samplesForToday() -> [ActivitySample] {
        let calendar = Calendar.current
        return loadSamples().filter {
            calendar.isDateInToday($0.timestamp)
        }
    }

    func calculateTodayStats() -> DailyStats {
        let samples = samplesForToday()
        var stats = DailyStats(date: Date())

        var previousBundleId: String?

        for sample in samples {
            stats.samplesCount += 1

            if sample.isActive {
                stats.activeSeconds += sample.durationSeconds
            } else {
                stats.idleSeconds += sample.durationSeconds
            }

            if sample.isProductive {
                stats.productiveSeconds += sample.durationSeconds
            }

            if sample.isActive && sample.category == .distracting {
                stats.distractingSeconds += sample.durationSeconds
            }

            if let previousBundleId,
               let currentBundleId = sample.bundleIdentifier,
               previousBundleId != currentBundleId {
                stats.appSwitches += 1
            }

            previousBundleId = sample.bundleIdentifier
        }

        return stats
    }
}
