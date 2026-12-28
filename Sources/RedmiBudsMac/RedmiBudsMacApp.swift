import AppKit
import SwiftUI

@MainActor
final class RedmiBudsAppDelegate: NSObject, NSApplicationDelegate {
    weak var manager: BudsManager?
    var openMainWindowAction: (() -> Void)?
    private var observers: [NSObjectProtocol] = []
    private var hasPresentedInitially = false
    private var isTerminating = false

    func applicationWillFinishLaunching(_ notification: Notification) {
        guard Self.isRunningFromApplications() else {
            NSApp.terminate(nil)
            exit(0)
        }
        NSApp.setActivationPolicy(.regular)
        ProcessInfo.processInfo.automaticTerminationSupportEnabled = true
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        let nc = NotificationCenter.default

        observers.append(nc.addObserver(
            forName: NSWindow.willCloseNotification,
            object: nil,
            queue: .main
        ) { [weak self] note in
            let closedID = (note.object as? NSWindow).map(ObjectIdentifier.init)
            MainActor.assumeIsolated {
                guard let self, let closedID,
                      let closedWindow = NSApp.windows.first(where: { ObjectIdentifier($0) == closedID }),
                      Self.isPrimaryAppWindow(closedWindow) else { return }
                DispatchQueue.main.async {
                    let hasRemainingPrimaryWindow = NSApp.windows.contains { win in
                        ObjectIdentifier(win) != closedID && Self.isPrimaryAppWindow(win) && (win.isVisible || win.isMiniaturized)
                    }
                    if !hasRemainingPrimaryWindow {
                        self.isTerminating = true
                        NSApp.terminate(nil)
                    }
                }
            }
        })

        let powerNames: [Notification.Name] = [
            NSApplication.didBecomeActiveNotification,
            NSApplication.didResignActiveNotification,
            NSApplication.didHideNotification,
            NSApplication.didUnhideNotification,
            NSWindow.didChangeOcclusionStateNotification
        ]
        for name in powerNames {
            observers.append(nc.addObserver(forName: name, object: nil, queue: .main) { [weak self] _ in
                Task { @MainActor [weak self] in
                    self?.syncPowerMode()
                }
            })
        }

        DispatchQueue.main.async { [weak self] in
            self?.presentInitialPanelIfNeeded()
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { [weak self] in
            guard let self, !self.isTerminating else { return }
            let hasVisibleMainWindow = NSApp.windows.contains { Self.isPrimaryAppWindow($0) && $0.isVisible }
            if !hasVisibleMainWindow || !self.hasPresentedInitially {
                self.showMainPanel(forceFocus: true)
            }
        }
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        showMainPanel(forceFocus: true)
        return true
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        true
    }

    func applicationWillTerminate(_ notification: Notification) {
        isTerminating = true
        let nc = NotificationCenter.default
        for obs in observers {
            nc.removeObserver(obs)
        }
        observers.removeAll()
        manager?.disconnectBluetooth()
    }

    func presentInitialPanelIfNeeded() {
        guard !hasPresentedInitially, !isTerminating else { return }
        showMainPanel(forceFocus: true)
        if NSApp.windows.contains(where: { Self.isPrimaryAppWindow($0) && $0.isVisible }) {
            hasPresentedInitially = true
        }
    }

    func showMainPanel(forceFocus: Bool = true) {
        guard !isTerminating else { return }
        NSApp.setActivationPolicy(.regular)
        if NSApp.isHidden {
            NSApp.unhide(nil)
        }

        if let window = NSApp.windows.first(where: Self.isPrimaryAppWindow) {
            if window.isMiniaturized {
                window.deminiaturize(nil)
            }
            window.makeKeyAndOrderFront(nil)
            if forceFocus {
                window.orderFrontRegardless()
            }
        } else {
            openMainWindowAction?()
            DispatchQueue.main.async { [weak self] in
                guard let self, !self.isTerminating,
                      let window = NSApp.windows.first(where: Self.isPrimaryAppWindow) else { return }
                if window.isMiniaturized {
                    window.deminiaturize(nil)
                }
                window.makeKeyAndOrderFront(nil)
                if forceFocus {
                    window.orderFrontRegardless()
                }
            }
        }

        if forceFocus {
            NSApp.activate(ignoringOtherApps: true)
        }
        syncPowerMode()
    }

    private func syncPowerMode() {
        let hasVisibleWindow = NSApp.windows.contains { win in
            Self.isPrimaryAppWindow(win)
                && win.occlusionState.contains(.visible)
                && !win.isMiniaturized
        }
        let shouldPausePolling = NSApp.isHidden || !hasVisibleWindow
        manager?.setPowerMode(paused: shouldPausePolling, lowPower: !NSApp.isActive)
    }

    private static func isRunningFromApplications() -> Bool {
        let path = Bundle.main.bundleURL.standardizedFileURL.path
        let userApps = NSHomeDirectory() + "/Applications/"
        return path.hasPrefix("/Applications/") || path.hasPrefix(userApps)
    }

    private static func isPrimaryAppWindow(_ window: NSWindow) -> Bool {
        let className = String(describing: type(of: window))
        if className.contains("MenuBarExtra") || className.contains("StatusBar") {
            return false
        }
        return window.identifier?.rawValue == "main"
            || (window.level == .normal && window.styleMask.contains(.closable))
    }
}

@main
struct RedmiBudsMacApp: App {
    @NSApplicationDelegateAdaptor(RedmiBudsAppDelegate.self) private var appDelegate
    @StateObject private var manager = BudsManager()
    @Environment(\.openWindow) private var openWindow

    var body: some Scene {
        Window("Redmi Buds 6 Play", id: "main") {
            ContentView(manager: manager)
                .onAppear {
                    appDelegate.manager = manager
                    appDelegate.openMainWindowAction = { [openWindow] in
                        openWindow(id: "main")
                    }
                    DispatchQueue.main.async {
                        appDelegate.presentInitialPanelIfNeeded()
                    }
                }
        }
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 820, height: 640)
        .defaultPosition(.center)

        MenuBarExtra {
            VStack(alignment: .leading, spacing: 6) {
                Text(manager.deviceName)
                    .font(.headline)
                Text(manager.statusText)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Divider()

                if let l = manager.leftBattery, let r = manager.rightBattery {
                    Text("Bateria: E \(l.percent)%  •  D \(r.percent)%" + (manager.caseBattery.map { "  •  Case \($0.percent)%" } ?? ""))
                } else {
                    Text("Bateria: indisponível")
                }

                Menu("Equalizador (\(manager.selectedEq.title))") {
                    ForEach(EqPreset.allCases) { preset in
                        Button(preset.title) {
                            manager.setEqPreset(preset)
                        }
                    }
                }
                .disabled(!manager.isConnected)

                Toggle("Baixa Latência", isOn: Binding(
                    get: { manager.lowLatencyEnabled },
                    set: { manager.setLowLatency($0) }
                ))
                .disabled(!manager.isConnected)

                Divider()

                Button("Abrir Painel Completo") {
                    openWindow(id: "main")
                    appDelegate.showMainPanel(forceFocus: true)
                }
                Button("Sair") {
                    NSApp.terminate(nil)
                }
            }
            .padding(6)
        } label: {
            if let l = manager.leftBattery, let r = manager.rightBattery {
                Label("\(min(l.percent, r.percent))%", systemImage: "earbuds")
            } else {
                Label("Buds", systemImage: "earbuds")
            }
        }
    }
}
