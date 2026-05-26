import Foundation

final class AppClassifier {
    private let productiveBundleIds: Set<String> = [
        "com.microsoft.VSCode",
        "com.apple.dt.Xcode",
        "com.googlecode.iterm2",
        "com.apple.Terminal",
        "com.figma.Desktop",
        "notion.id",
        "com.jetbrains.intellij",
        "com.jetbrains.AppCode",
        "com.jetbrains.WebStorm",
        "com.jetbrains.PyCharm",
        "com.sublimetext.4",
        "com.github.atom",
        "md.obsidian",
        "com.openai.chat",
        "com.mitchellh.ghostty"
    ]

    private let distractingBundleIds: Set<String> = [
        "com.valvesoftware.steam",
        "com.spotify.client",
        "com.netflix.Netflix",
        "com.apple.TV",
        "com.tinyspeck.slackmacgap"
    ]

    private let productiveNames: Set<String> = [
        "Visual Studio Code",
        "Xcode",
        "Terminal",
        "iTerm",
        "iTerm2",
        "Figma",
        "Notion",
        "Obsidian",
        "IntelliJ IDEA",
        "WebStorm",
        "PyCharm",
        "Sublime Text",
        "ChatGPT",
        "Ghostty"
    ]

    private let distractingNames: Set<String> = [
        "Steam",
        "Netflix",
        "TV",
        "Spotify",
        "Discord",
        "Telegram"
    ]

    func classify(appName: String, bundleIdentifier: String?) -> AppCategory {
        if let bundleIdentifier {
            if productiveBundleIds.contains(bundleIdentifier) {
                return .productive
            }

            if distractingBundleIds.contains(bundleIdentifier) {
                return .distracting
            }
        }

        if productiveNames.contains(appName) {
            return .productive
        }

        if distractingNames.contains(appName) {
            return .distracting
        }

        if appName == "Finder" || appName == "Preview" || appName == "System Settings" {
            return .neutral
        }

        return .unknown
    }
}
