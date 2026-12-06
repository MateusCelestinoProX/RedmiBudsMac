import SwiftUI

@main
struct RedmiBudsMacApp: App {
    @StateObject private var manager = BudsManager()
    @Environment(\.openWindow) private var openWindow

    var body: some Scene {
        WindowGroup("Redmi Buds 6 Play", id: "main") {
            ContentView(manager: manager)
        }
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 820, height: 640)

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
                    NSApp.activate(ignoringOtherApps: true)
                    openWindow(id: "main")
                }
                Button("Sincronizar") {
                    manager.refreshAll()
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
