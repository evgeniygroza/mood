import AppKit
import SwiftUI
import Combine

final class MenuBarController {
    private let statusItem: NSStatusItem
    private let popover: NSPopover
    private var cancellables = Set<AnyCancellable>()

    private let activityMonitor: ActivityMonitor

    init(activityMonitor: ActivityMonitor) {
        self.activityMonitor = activityMonitor

        self.statusItem = NSStatusBar.system.statusItem(
            withLength: 32
        )

        self.popover = NSPopover()
        self.popover.behavior = .transient
        self.popover.contentSize = NSSize(width: 320, height: 420)
        self.popover.contentViewController = NSHostingController(
            rootView: PopoverView()
                .environmentObject(activityMonitor)
        )

        configureStatusItem()
        observeMood()
    }

    private func configureStatusItem() {
        guard let button = statusItem.button else {
            return
        }

        button.image = menuBarImage(named: activityMonitor.currentMood.imageName)
        button.imagePosition = .imageOnly
        button.action = #selector(togglePopover)
        button.target = self
    }

    private func observeMood() {
        activityMonitor.$currentMood
            .receive(on: DispatchQueue.main)
            .sink { [weak self] mood in
                self?.statusItem.button?.image = self?.menuBarImage(named: mood.imageName)
            }
            .store(in: &cancellables)
    }

    private func menuBarImage(named name: String) -> NSImage? {
        guard let sourceImage = NSImage(named: name) else {
            print("Missing menu bar image:", name)
            return nil
        }

        let targetSize = NSSize(width: 28, height: 22)
        let image = NSImage(size: targetSize)

        image.lockFocus()
        sourceImage.draw(
            in: NSRect(origin: .zero, size: targetSize),
            from: .zero,
            operation: .sourceOver,
            fraction: 1.0
        )
        image.unlockFocus()

        image.isTemplate = false
        return image
    }

    @objc private func togglePopover() {
        guard let button = statusItem.button else {
            return
        }

        if popover.isShown {
            popover.performClose(nil)
        } else {
            popover.show(
                relativeTo: button.bounds,
                of: button,
                preferredEdge: .minY
            )

            NSApp.activate(ignoringOtherApps: true)
        }
    }
}
