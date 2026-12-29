import AppKit
import SwiftUI

enum NavFocusID {
    static let headerAction = "header.action"

    static func sidebar(_ tab: BudsTab) -> String {
        "sidebar.\(tab.rawValue)"
    }

    static let overviewEq = "overview.eq"
    static let overviewLatency = "overview.latency"
    static let overviewMic = "overview.mic"

    static func eq(_ preset: EqPreset) -> String {
        "eq.\(preset.rawValue)"
    }

    static func gesture(_ type: GestureType, isLeft: Bool) -> String {
        "gesture.\(type.rawValue).\(isLeft ? "L" : "R")"
    }

    static let settingsLatency = "settings.latency"
    static let settingsHdAudio = "settings.hdAudio"

    static let bgAdvance = "bg.advance"
    static let bgRandomize = "bg.randomize"
    static func bgTab(_ category: BinauralBgCategory) -> String {
        "bg.tab.\(category.rawValue)"
    }
    static let bgSearch = "bg.search"
    static let bgClear = "bg.clear"
    static func bgItem(_ id: String) -> String {
        "bg.item.\(id)"
    }
    static let bgSliderBlur = "bg.slider.blur"
    static let bgSliderDim = "bg.slider.dim"
    static let bgSliderSpeed = "bg.slider.speed"
}

enum NavDirection {
    case up, down, left, right
}

struct NavEditingGesture: Equatable {
    let type: GestureType
    let isLeft: Bool
    let originalAction: GestureAction
    var pendingAction: GestureAction
}

struct NavFramesPreferenceKey: PreferenceKey {
    static var defaultValue: [String: CGRect] = [:]
    static func reduce(value: inout [String: CGRect], nextValue: () -> [String: CGRect]) {
        value.merge(nextValue(), uniquingKeysWith: { _, new in new })
    }
}

struct NavContext {
    let selectedTab: BudsTab
    let manager: BudsManager
    let activeBgCategoryTab: BinauralBgCategory
    let bgSearchQuery: String
    let backgroundId: String
    let filteredBgItems: [BinauralBackgroundItem]
    let bgBlur: Double
    let bgDim: Double
    let bgSpeedSec: Double

    let selectTab: (BudsTab) -> Void
    let focusSearchField: (Bool) -> Void
    let setSearchQuery: (String) -> Void
    let setBgCategoryTab: (BinauralBgCategory) -> Void
    let selectBackground: (String) -> Void
    let advanceBackground: () -> Void
    let randomizeBackground: () -> Void
    let adjustBlur: (Double) -> Void
    let adjustDim: (Double) -> Void
    let adjustSpeed: (Double) -> Void
    let scrollTo: (String) -> Void
}

@MainActor
final class KeyboardNavController: ObservableObject {
    @Published var focusedId: String?
    @Published var isActive = false
    @Published var editingGesture: NavEditingGesture?

    var itemFrames: [String: CGRect] = [:]
    var contextProvider: (() -> NavContext)?

    private var keyMonitor: Any?
    private var mouseMonitor: Any?
    private let gestureOrder: [GestureType] = [.doubleTap, .tripleTap, .longPress, .singleTap]

    func startMonitoring() {
        stopMonitoring()

        keyMonitor = NSEvent.addLocalMonitorForEvents(matching: [.keyDown]) { [weak self] event in
            guard let self else { return event }
            let consumed = MainActor.assumeIsolated {
                self.handleKeyDown(event)
            }
            return consumed ? nil : event
        }

        mouseMonitor = NSEvent.addLocalMonitorForEvents(matching: [.leftMouseDown]) { [weak self] event in
            guard let self else { return event }
            MainActor.assumeIsolated {
                if self.isActive || self.focusedId != nil || self.editingGesture != nil {
                    self.clearFocus(cancelGestureEdit: true)
                }
            }
            return event
        }
    }

    func stopMonitoring() {
        if let keyMonitor {
            NSEvent.removeMonitor(keyMonitor)
            self.keyMonitor = nil
        }
        if let mouseMonitor {
            NSEvent.removeMonitor(mouseMonitor)
            self.mouseMonitor = nil
        }
    }

    func isFocused(_ id: String) -> Bool {
        isActive && focusedId == id
    }

    func isEditing(_ type: GestureType, isLeft: Bool) -> Bool {
        editingGesture?.type == type && editingGesture?.isLeft == isLeft
    }

    func previewAction(for type: GestureType, isLeft: Bool, fallback: GestureAction) -> GestureAction {
        if let editing = editingGesture, editing.type == type, editing.isLeft == isLeft {
            return editing.pendingAction
        }
        return fallback
    }

    func clearFocus(cancelGestureEdit: Bool = false) {
        if cancelGestureEdit {
            editingGesture = nil
        }
        isActive = false
        focusedId = nil
    }

    func focus(_ id: String, ctx: NavContext? = nil, scroll: Bool = true) {
        isActive = true
        focusedId = id
        let resolvedCtx = ctx ?? contextProvider?()
        if let resolvedCtx {
            resolvedCtx.focusSearchField(id == NavFocusID.bgSearch)
            if scroll {
                resolvedCtx.scrollTo(id)
            }
        }
    }

    private func handleKeyDown(_ event: NSEvent) -> Bool {
        guard let window = event.window, window.isKeyWindow else { return false }
        let mods = event.modifierFlags.intersection([.command, .control, .option])
        if !mods.isEmpty { return false }
        guard let ctx = contextProvider?() else { return false }

        let keyCode = event.keyCode
        let isRepeat = event.isARepeat
        let isShift = event.modifierFlags.contains(.shift)

        // 53 = Escape
        if keyCode == 53 {
            if isRepeat { return true }
            return handleEscape(ctx: ctx)
        }

        // 36 = Return, 76 = Numpad Enter
        if keyCode == 36 || keyCode == 76 {
            if isRepeat { return true }
            return handleEnter(ctx: ctx)
        }

        // 48 = Tab
        if keyCode == 48 {
            if isRepeat { return true }
            return handleTabSwitch(reverse: isShift, ctx: ctx)
        }

        // Arrows: 126 Up, 125 Down, 123 Left, 124 Right
        let direction: NavDirection? = {
            switch keyCode {
            case 126: return .up
            case 125: return .down
            case 123: return .left
            case 124: return .right
            default: return nil
            }
        }()

        guard let dir = direction else { return false }

        // Allow left/right cursor movement inside active search text field unless at edges
        if focusedId == NavFocusID.bgSearch,
           let textEditor = window.firstResponder as? NSTextView,
           (dir == .left || dir == .right) {
            let textLen = textEditor.string.count
            let sel = textEditor.selectedRange()
            if dir == .left && (sel.location > 0 || sel.length > 0) { return false }
            if dir == .right && (sel.location + sel.length < textLen || sel.length > 0) { return false }
        }

        return handleArrow(dir, isShift: isShift, ctx: ctx)
    }

    // MARK: - Escape (Hierarquia Inteligente)

    private func handleEscape(ctx: NavContext) -> Bool {
        // 1. Cancela edição inline de gesto sem gravar no fone
        if let editing = editingGesture {
            editingGesture = nil
            focus(NavFocusID.gesture(editing.type, isLeft: editing.isLeft), ctx: ctx)
            return true
        }

        let hasSearchQuery = !ctx.bgSearchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty

        // 2. Busca em Backgrounds: 1º Esc limpa texto; 2º Esc sai da busca
        let isEditingSearch = ctx.selectedTab == .atmosphere
            && (focusedId == NavFocusID.bgSearch || NSApp.keyWindow?.firstResponder is NSTextView)
        if isEditingSearch {
            if hasSearchQuery {
                ctx.setSearchQuery("")
                focus(NavFocusID.bgSearch, ctx: ctx, scroll: false)
                return true
            }
            ctx.focusSearchField(false)
            if let first = ctx.filteredBgItems.first {
                focus(NavFocusID.bgItem(first.id), ctx: ctx)
            } else {
                focus(NavFocusID.bgTab(ctx.activeBgCategoryTab), ctx: ctx)
            }
            return true
        }

        // 3. Se estiver em Backgrounds com filtro ativo fora do TextField, limpa primeiro
        if ctx.selectedTab == .atmosphere && hasSearchQuery {
            ctx.setSearchQuery("")
            if let current = focusedId, current.hasPrefix("bg.item.") || current == NavFocusID.bgClear {
                focus(NavFocusID.bgTab(ctx.activeBgCategoryTab), ctx: ctx)
            } else {
                focus(focusedId ?? NavFocusID.bgTab(ctx.activeBgCategoryTab), ctx: ctx, scroll: false)
            }
            return true
        }

        // 4. Se o foco estiver dentro da área de detalhes, retorna para a aba ativa na Sidebar
        if isActive, let current = focusedId, !current.hasPrefix("sidebar.") {
            focus(NavFocusID.sidebar(ctx.selectedTab), ctx: ctx)
            return true
        }

        // 5. Na Sidebar: volta para Visão Geral; se já estiver lá, apenas desativa o anel visual
        if ctx.selectedTab != .overview {
            ctx.selectTab(.overview)
            focus(NavFocusID.sidebar(.overview), ctx: ctx)
            return true
        }

        ctx.focusSearchField(false)
        clearFocus(cancelGestureEdit: false)
        return true
    }

    // MARK: - Enter (Ativação Contextual)

    private func handleEnter(ctx: NavContext) -> Bool {
        // Sem foco ativo ainda: se estiver digitando na busca, salta para o 1º resultado
        guard isActive, let current = focusedId else {
            if ctx.selectedTab == .atmosphere, NSApp.keyWindow?.firstResponder is NSTextView {
                ctx.focusSearchField(false)
                if let first = ctx.filteredBgItems.first {
                    focus(NavFocusID.bgItem(first.id), ctx: ctx)
                }
                return true
            }
            focus(initialTarget(for: ctx), ctx: ctx)
            return true
        }

        // Confirmar edição de gesto ativa (envia um único pacote RCSP)
        if let editing = editingGesture {
            let chosen = editing.pendingAction
            editingGesture = nil
            if chosen != editing.originalAction {
                ctx.manager.setGesture(editing.type, isLeft: editing.isLeft, action: chosen)
            }
            focus(NavFocusID.gesture(editing.type, isLeft: editing.isLeft), ctx: ctx)
            return true
        }

        // Sidebar: troca aba; se já for a aba ativa, entra no conteúdo à direita
        if current.hasPrefix("sidebar.") {
            let raw = String(current.dropFirst("sidebar.".count))
            if let tab = BudsTab(rawValue: raw) {
                if ctx.selectedTab != tab {
                    ctx.selectTab(tab)
                    focus(NavFocusID.sidebar(tab), ctx: ctx)
                } else {
                    focus(firstDetailTarget(for: tab, ctx: ctx), ctx: ctx)
                }
            }
            return true
        }

        // Header: Conectar / Desconectar
        if current == NavFocusID.headerAction {
            if ctx.manager.isConnected {
                ctx.manager.disconnectBluetooth()
            } else if !ctx.manager.isConnecting {
                ctx.manager.connectAndSync()
            }
            focus(NavFocusID.headerAction, ctx: ctx, scroll: false)
            return true
        }

        // Overview: atalhos rápidos
        if current == NavFocusID.overviewEq {
            ctx.selectTab(.sound)
            DispatchQueue.main.async { [weak self] in
                self?.focus(NavFocusID.eq(ctx.manager.selectedEq), ctx: nil)
            }
            return true
        }
        if current == NavFocusID.overviewLatency {
            if ctx.manager.isConnected {
                ctx.manager.setLowLatency(!ctx.manager.lowLatencyEnabled)
            }
            focus(NavFocusID.overviewLatency, ctx: ctx, scroll: false)
            return true
        }
        if current == NavFocusID.overviewMic {
            ctx.selectTab(.settings)
            DispatchQueue.main.async { [weak self] in
                self?.focus(NavFocusID.settingsHdAudio, ctx: nil)
            }
            return true
        }

        // EQ
        if current.hasPrefix("eq.") {
            if let raw = UInt8(current.dropFirst("eq.".count)), let preset = EqPreset(rawValue: raw) {
                if ctx.manager.isConnected {
                    ctx.manager.setEqPreset(preset)
                }
                focus(current, ctx: ctx, scroll: false)
            }
            return true
        }

        // Gestos: entra no modo de edição inline (↑↓←→ escolhem ação, Enter grava, Esc cancela)
        if current.hasPrefix("gesture.") {
            guard ctx.manager.isConnected else { return true }
            let comps = current.split(separator: ".")
            if comps.count == 3, let raw = UInt8(comps[1]), let gType = GestureType(rawValue: raw) {
                let isLeft = comps[2] == "L"
                let pair = ctx.manager.gestures[gType] ?? (.unassigned, .unassigned)
                let orig = isLeft ? pair.left : pair.right
                editingGesture = NavEditingGesture(
                    type: gType,
                    isLeft: isLeft,
                    originalAction: orig,
                    pendingAction: orig
                )
                focus(current, ctx: ctx, scroll: false)
            }
            return true
        }

        // Settings toggles
        if current == NavFocusID.settingsLatency {
            if ctx.manager.isConnected {
                ctx.manager.setLowLatency(!ctx.manager.lowLatencyEnabled)
            }
            focus(current, ctx: ctx, scroll: false)
            return true
        }
        if current == NavFocusID.settingsHdAudio {
            ctx.manager.protectHdAudio.toggle()
            focus(current, ctx: ctx, scroll: false)
            return true
        }

        // Backgrounds
        if current == NavFocusID.bgAdvance {
            ctx.advanceBackground()
            focus(current, ctx: ctx, scroll: false)
            return true
        }
        if current == NavFocusID.bgRandomize {
            ctx.randomizeBackground()
            focus(current, ctx: ctx, scroll: false)
            return true
        }
        if current.hasPrefix("bg.tab.") {
            let raw = String(current.dropFirst("bg.tab.".count))
            if let cat = BinauralBgCategory(rawValue: raw) {
                let hasQuery = !ctx.bgSearchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                if ctx.activeBgCategoryTab == cat && !hasQuery {
                    if let first = BinauralBackgroundCatalog.items(in: cat).first {
                        focus(NavFocusID.bgItem(first.id), ctx: ctx)
                    }
                } else {
                    ctx.setSearchQuery("")
                    ctx.setBgCategoryTab(cat)
                    focus(current, ctx: ctx, scroll: false)
                }
            }
            return true
        }
        if current == NavFocusID.bgSearch {
            ctx.focusSearchField(false)
            if let first = ctx.filteredBgItems.first {
                focus(NavFocusID.bgItem(first.id), ctx: ctx)
            }
            return true
        }
        if current == NavFocusID.bgClear {
            ctx.setSearchQuery("")
            focus(NavFocusID.bgSearch, ctx: ctx, scroll: false)
            return true
        }
        if current.hasPrefix("bg.item.") {
            let id = String(current.dropFirst("bg.item.".count))
            ctx.selectBackground(id)
            focus(current, ctx: ctx, scroll: false)
            return true
        }

        // Sliders: mantém foco visual destacado (Left/Right ajustam valor)
        if current == NavFocusID.bgSliderBlur || current == NavFocusID.bgSliderDim || current == NavFocusID.bgSliderSpeed {
            focus(current, ctx: ctx, scroll: false)
            return true
        }

        return true
    }

    // MARK: - Tab (Alternância Sidebar <-> Detalhes)

    private func handleTabSwitch(reverse: Bool, ctx: NavContext) -> Bool {
        guard isActive, let current = focusedId else {
            focus(initialTarget(for: ctx), ctx: ctx)
            return true
        }
        if current.hasPrefix("sidebar.") {
            focus(firstDetailTarget(for: ctx.selectedTab, ctx: ctx), ctx: ctx)
        } else {
            focus(NavFocusID.sidebar(ctx.selectedTab), ctx: ctx)
        }
        return true
    }

    // MARK: - Arrows (Navegação Espacial)

    private func handleArrow(_ dir: NavDirection, isShift: Bool, ctx: NavContext) -> Bool {
        // Modo de edição inline de gesto: setinhas trocam o preview local sem spammar Bluetooth
        if var editing = editingGesture {
            let all = GestureAction.allCases
            guard let idx = all.firstIndex(of: editing.pendingAction) else { return true }
            let delta = (dir == .down || dir == .right) ? 1 : -1
            let nextIdx = (idx + delta + all.count) % all.count
            editing.pendingAction = all[nextIdx]
            editingGesture = editing
            return true
        }

        guard isActive, let current = focusedId else {
            if ctx.selectedTab == .atmosphere, NSApp.keyWindow?.firstResponder is NSTextView, dir == .down {
                ctx.focusSearchField(false)
                if let first = ctx.filteredBgItems.first {
                    focus(NavFocusID.bgItem(first.id), ctx: ctx)
                }
                return true
            }
            focus(initialTarget(for: ctx), ctx: ctx)
            return true
        }

        // Sliders: Left/Right ajustam o valor (Shift = passo 5x)
        let multiplier: Double = isShift ? 5 : 1
        if current == NavFocusID.bgSliderBlur && (dir == .left || dir == .right) {
            let delta = (dir == .right ? 1.0 : -1.0) * multiplier
            ctx.adjustBlur(min(25, max(0, ctx.bgBlur + delta)))
            return true
        }
        if current == NavFocusID.bgSliderDim && (dir == .left || dir == .right) {
            let delta = (dir == .right ? 1.0 : -1.0) * multiplier
            ctx.adjustDim(min(90, max(0, ctx.bgDim + delta)))
            return true
        }
        if current == NavFocusID.bgSliderSpeed && (dir == .left || dir == .right) {
            let delta = (dir == .right ? 1.0 : -1.0) * multiplier
            ctx.adjustSpeed(min(200, max(5, ctx.bgSpeedSec + delta)))
            return true
        }

        if let next = resolveNext(from: current, dir: dir, ctx: ctx) {
            focus(next, ctx: ctx)
        }
        return true
    }

    private func initialTarget(for ctx: NavContext) -> String {
        if ctx.selectedTab == .atmosphere {
            let active = ctx.filteredBgItems.first {
                $0.id == ctx.backgroundId || (ctx.backgroundId == "acidsquares" && $0.id == "ancidsquares")
            }
            if let active { return NavFocusID.bgItem(active.id) }
            if let first = ctx.filteredBgItems.first { return NavFocusID.bgItem(first.id) }
        }
        return NavFocusID.sidebar(ctx.selectedTab)
    }

    private func firstDetailTarget(for tab: BudsTab, ctx: NavContext) -> String {
        switch tab {
        case .overview:
            return NavFocusID.overviewEq
        case .sound:
            return NavFocusID.eq(ctx.manager.selectedEq)
        case .gestures:
            return NavFocusID.gesture(.doubleTap, isLeft: true)
        case .settings:
            return NavFocusID.settingsLatency
        case .atmosphere:
            let active = ctx.filteredBgItems.first {
                $0.id == ctx.backgroundId || (ctx.backgroundId == "acidsquares" && $0.id == "ancidsquares")
            }
            if let active { return NavFocusID.bgItem(active.id) }
            return NavFocusID.bgTab(ctx.activeBgCategoryTab)
        }
    }

    private func resolveNext(from current: String, dir: NavDirection, ctx: NavContext) -> String? {
        // 1. Sidebar (↑/↓ navegam e já trocam a aba; → entra na aba em foco)
        if current.hasPrefix("sidebar.") {
            let tabs = BudsTab.allCases
            let raw = String(current.dropFirst("sidebar.".count))
            guard let idx = tabs.firstIndex(where: { $0.rawValue == raw }) else { return nil }
            switch dir {
            case .up:
                guard idx > 0 else { return nil }
                let targetTab = tabs[idx - 1]
                ctx.selectTab(targetTab)
                return NavFocusID.sidebar(targetTab)
            case .down:
                guard idx < tabs.count - 1 else { return nil }
                let targetTab = tabs[idx + 1]
                ctx.selectTab(targetTab)
                return NavFocusID.sidebar(targetTab)
            case .right:
                let tab = tabs[idx]
                if ctx.selectedTab != tab {
                    ctx.selectTab(tab)
                }
                return firstDetailTarget(for: tab, ctx: ctx)
            case .left:
                return nil
            }
        }

        // 2. Header Action
        if current == NavFocusID.headerAction {
            switch dir {
            case .left:
                return NavFocusID.sidebar(ctx.selectedTab)
            case .down:
                if ctx.selectedTab == .atmosphere { return NavFocusID.bgAdvance }
                return firstDetailTarget(for: ctx.selectedTab, ctx: ctx)
            case .up, .right:
                return nil
            }
        }

        // 3. Overview
        let overviewRow = [NavFocusID.overviewEq, NavFocusID.overviewLatency, NavFocusID.overviewMic]
        if let idx = overviewRow.firstIndex(of: current) {
            switch dir {
            case .up: return NavFocusID.headerAction
            case .left: return idx > 0 ? overviewRow[idx - 1] : NavFocusID.sidebar(.overview)
            case .right: return idx < overviewRow.count - 1 ? overviewRow[idx + 1] : nil
            case .down: return nil
            }
        }

        // 4. EQ
        if current.hasPrefix("eq.") {
            let presets = EqPreset.allCases
            guard let raw = UInt8(current.dropFirst("eq.".count)),
                  let idx = presets.firstIndex(where: { $0.rawValue == raw }) else { return nil }
            switch dir {
            case .up: return idx > 0 ? NavFocusID.eq(presets[idx - 1]) : NavFocusID.headerAction
            case .down: return idx < presets.count - 1 ? NavFocusID.eq(presets[idx + 1]) : nil
            case .left: return NavFocusID.sidebar(.sound)
            case .right: return nil
            }
        }

        // 5. Gestos (grade 4x2)
        if current.hasPrefix("gesture.") {
            let comps = current.split(separator: ".")
            guard comps.count == 3,
                  let raw = UInt8(comps[1]),
                  let gType = GestureType(rawValue: raw),
                  let rowIdx = gestureOrder.firstIndex(of: gType) else { return nil }
            let isLeft = comps[2] == "L"
            switch dir {
            case .up:
                return rowIdx > 0 ? NavFocusID.gesture(gestureOrder[rowIdx - 1], isLeft: isLeft) : NavFocusID.headerAction
            case .down:
                return rowIdx < gestureOrder.count - 1 ? NavFocusID.gesture(gestureOrder[rowIdx + 1], isLeft: isLeft) : nil
            case .left:
                return isLeft ? NavFocusID.sidebar(.gestures) : NavFocusID.gesture(gType, isLeft: true)
            case .right:
                return isLeft ? NavFocusID.gesture(gType, isLeft: false) : nil
            }
        }

        // 6. Settings
        if current == NavFocusID.settingsLatency {
            switch dir {
            case .up: return NavFocusID.headerAction
            case .down: return NavFocusID.settingsHdAudio
            case .left: return NavFocusID.sidebar(.settings)
            case .right: return nil
            }
        }
        if current == NavFocusID.settingsHdAudio {
            switch dir {
            case .up: return NavFocusID.settingsLatency
            case .left: return NavFocusID.sidebar(.settings)
            case .down, .right: return nil
            }
        }

        // 7. Backgrounds (Atmosphere)
        return resolveAtmosphereNext(from: current, dir: dir, ctx: ctx)
    }

    private func resolveAtmosphereNext(from current: String, dir: NavDirection, ctx: NavContext) -> String? {
        let tabs = BinauralBgCategory.allCases.map { NavFocusID.bgTab($0) }
        let gridIds = ctx.filteredBgItems.map { NavFocusID.bgItem($0.id) }
        let hasClear = !ctx.bgSearchQuery.isEmpty

        if current == NavFocusID.bgAdvance {
            switch dir {
            case .up: return NavFocusID.headerAction
            case .left: return NavFocusID.sidebar(.atmosphere)
            case .right: return NavFocusID.bgRandomize
            case .down: return NavFocusID.bgTab(ctx.activeBgCategoryTab)
            }
        }
        if current == NavFocusID.bgRandomize {
            switch dir {
            case .up: return NavFocusID.headerAction
            case .left: return NavFocusID.bgAdvance
            case .down: return NavFocusID.bgSearch
            case .right: return nil
            }
        }

        if let idx = tabs.firstIndex(of: current) {
            switch dir {
            case .up: return NavFocusID.bgAdvance
            case .left: return idx > 0 ? tabs[idx - 1] : NavFocusID.sidebar(.atmosphere)
            case .right: return idx < tabs.count - 1 ? tabs[idx + 1] : NavFocusID.bgSearch
            case .down: return gridIds.first ?? NavFocusID.bgSliderBlur
            }
        }

        if current == NavFocusID.bgSearch {
            switch dir {
            case .up: return NavFocusID.bgRandomize
            case .left: return tabs.last
            case .right: return hasClear ? NavFocusID.bgClear : nil
            case .down: return gridIds.first ?? NavFocusID.bgSliderBlur
            }
        }

        if current == NavFocusID.bgClear {
            switch dir {
            case .up: return NavFocusID.bgRandomize
            case .left: return NavFocusID.bgSearch
            case .down: return gridIds.first ?? NavFocusID.bgSliderBlur
            case .right: return nil
            }
        }

        if current.hasPrefix("bg.item.") {
            if let spatial = pickBestSpatial(from: current, candidates: gridIds, dir: dir) {
                return spatial
            }
            // Fallback por índice com contagem real de colunas (suporta LazyVGrid com itens off-screen)
            if let idx = gridIds.firstIndex(of: current) {
                let cols = estimateGridColumns(gridIds: gridIds)
                let col = idx % cols
                switch dir {
                case .left:
                    if col > 0 && idx - 1 >= 0 {
                        return gridIds[idx - 1]
                    }
                    return NavFocusID.sidebar(.atmosphere)
                case .right:
                    if col < cols - 1 && idx + 1 < gridIds.count {
                        return gridIds[idx + 1]
                    }
                    return nil
                case .up:
                    if idx - cols >= 0 {
                        return gridIds[idx - cols]
                    }
                    // Linha superior: mapeia coluna para a aba mais próxima ou campo de busca
                    if col == cols - 1 && cols > 1 {
                        return NavFocusID.bgSearch
                    }
                    if col < tabs.count {
                        return tabs[col]
                    }
                    return NavFocusID.bgSearch
                case .down:
                    if idx + cols < gridIds.count {
                        return gridIds[idx + cols]
                    }
                    let lastRowStart = ((gridIds.count - 1) / cols) * cols
                    if idx < lastRowStart {
                        return gridIds.last
                    }
                    return NavFocusID.bgSliderBlur
                }
            }
            return nil
        }

        if current == NavFocusID.bgSliderBlur {
            switch dir {
            case .up: return pickBottomGridCandidate(gridIds) ?? NavFocusID.bgSearch
            case .down: return NavFocusID.bgSliderDim
            case .left, .right: return nil
            }
        }
        if current == NavFocusID.bgSliderDim {
            switch dir {
            case .up: return NavFocusID.bgSliderBlur
            case .down: return NavFocusID.bgSliderSpeed
            case .left, .right: return nil
            }
        }
        if current == NavFocusID.bgSliderSpeed {
            switch dir {
            case .up: return NavFocusID.bgSliderDim
            case .down, .left, .right: return nil
            }
        }

        return nil
    }

    // Espelho do pickBestSpatial() do Binaural Pro
    private func pickBestSpatial(from current: String, candidates: [String], dir: NavDirection) -> String? {
        guard let curRect = itemFrames[current] else { return nil }
        let cx = curRect.midX
        let cy = curRect.midY

        var bestId: String?
        var bestScore = CGFloat.greatestFiniteMagnitude

        for cand in candidates where cand != current {
            guard let tRect = itemFrames[cand] else { continue }
            let tx = tRect.midX
            let ty = tRect.midY

            let hGap = max(0, max(tRect.minX - curRect.maxX, curRect.minX - tRect.maxX))
            let vGap = max(0, max(tRect.minY - curRect.maxY, curRect.minY - tRect.maxY))

            switch dir {
            case .right:
                let strictlyRight = tRect.minX >= curRect.maxX - 6
                let sameRowRight = vGap == 0 && tx > cx + 4
                if !strictlyRight && !sameRowRight { continue }
            case .left:
                let strictlyLeft = tRect.maxX <= curRect.minX + 6
                let sameRowLeft = vGap == 0 && tx < cx - 4
                if !strictlyLeft && !sameRowLeft { continue }
            case .down:
                let strictlyBelow = tRect.minY >= curRect.maxY - 6
                let sameColBelow = hGap == 0 && ty > cy + 4
                if !strictlyBelow && !sameColBelow { continue }
            case .up:
                let strictlyAbove = tRect.maxY <= curRect.minY + 6
                let sameColAbove = hGap == 0 && ty < cy - 4
                if !strictlyAbove && !sameColAbove { continue }
            }

            let dPrimary: CGFloat
            let dCross: CGFloat
            let tieBreak: CGFloat

            if dir == .down || dir == .up {
                let rawPrimary = dir == .down ? max(0, tRect.minY - curRect.maxY) : max(0, curRect.minY - tRect.maxY)
                dPrimary = rawPrimary == 0 ? abs(ty - cy) * 0.5 : rawPrimary
                dCross = hGap
                tieBreak = abs(tx - cx) * 0.05
            } else {
                let rawPrimary = dir == .right ? max(0, tRect.minX - curRect.maxX) : max(0, curRect.minX - tRect.maxX)
                dPrimary = rawPrimary == 0 ? abs(tx - cx) * 0.5 : rawPrimary
                dCross = vGap
                tieBreak = abs(ty - cy) * 0.05
            }

            let score = dPrimary + dCross * 3.5 + tieBreak
            if score < bestScore {
                bestScore = score
                bestId = cand
            }
        }
        return bestId
    }

    private func estimateGridColumns(gridIds: [String]) -> Int {
        let frames = gridIds.compactMap { itemFrames[$0] }
        guard let first = frames.min(by: { a, b in
            if abs(a.minY - b.minY) > 6 { return a.minY < b.minY }
            return a.minX < b.minX
        }) else {
            return 3
        }
        let sameRow = frames.filter { abs($0.minY - first.minY) <= 6 }
        return max(1, sameRow.count)
    }

    private func pickBottomGridCandidate(_ gridIds: [String]) -> String? {
        let withFrames = gridIds.compactMap { id -> (String, CGRect)? in
            guard let r = itemFrames[id] else { return nil }
            return (id, r)
        }
        guard !withFrames.isEmpty else { return gridIds.last }
        return withFrames.sorted { a, b in
            if abs(a.1.maxY - b.1.maxY) > 6 { return a.1.maxY > b.1.maxY }
            return a.1.minX < b.1.minX
        }.first?.0
    }
}
