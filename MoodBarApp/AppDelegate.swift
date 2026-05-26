import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    let activityMonitor = ActivityMonitor()
    private var menuBarController: MenuBarController?

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)

        let storage = StorageService()
        let classifier = AppClassifier()
        let moodEngine = MoodEngine()

        activityMonitor.configure(
            storage: storage,
            classifier: classifier,
            moodEngine: moodEngine
        )

        menuBarController = MenuBarController(activityMonitor: activityMonitor)

        PermissionService.requestAccessibilityPermissionIfNeeded()
        activityMonitor.start()
    }

    func applicationWillTerminate(_ notification: Notification) {
        activityMonitor.stop()
    }
}
