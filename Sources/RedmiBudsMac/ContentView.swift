import SwiftUI

enum BudsTab: String, CaseIterable, Identifiable {
    case overview = "Visão Geral"
    case sound = "Efeitos Sonoros"
    case gestures = "Gestos"
    case settings = "Configurações"
    case atmosphere = "Backgrounds"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .overview: return "earbuds"
        case .sound: return "slider.horizontal.3"
        case .gestures: return "hand.tap"
        case .atmosphere: return "sparkles"
        case .settings: return "gearshape"
        }
    }
}

struct ContentView: View {
    @ObservedObject var manager: BudsManager
    @StateObject private var nav = KeyboardNavController()
    @FocusState private var isSearchFieldFocused: Bool
    @State private var selectedTab: BudsTab = .overview

    @AppStorage("binaural_wallpaper_category") private var backgroundId: String = "strands"
    @AppStorage("binaural_bg_blur") private var bgBlur: Double = 0
    @AppStorage("binaural_bg_dim") private var bgDim: Double = 30
    @AppStorage("binaural_bg_speed") private var bgSpeedSec: Double = 10

    @State private var cycleTrigger: Int = 0
    @State private var activeBgCategoryTab: BinauralBgCategory = .shaders
    @State private var bgSearchQuery: String = ""

    private let shaderRotationTimer = Timer.publish(every: 10, on: .main, in: .common).autoconnect()

    private var activeBackgroundItem: BinauralBackgroundItem {
        BinauralBackgroundCatalog.item(for: backgroundId)
    }

    private var filteredBackgroundItems: [BinauralBackgroundItem] {
        let query = bgSearchQuery.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if query.isEmpty {
            return BinauralBackgroundCatalog.items(in: activeBgCategoryTab)
        }
        return BinauralBackgroundCatalog.all.filter {
            $0.name.lowercased().contains(query)
                || $0.id.lowercased().contains(query)
                || $0.desc.lowercased().contains(query)
        }
    }

    var body: some View {
        ScrollViewReader { scrollProxy in
            ZStack {
                ShaderBackgroundView(
                    categoryId: backgroundId,
                    blur: bgBlur,
                    dim: bgDim,
                    speedSec: bgSpeedSec,
                    cycleTrigger: cycleTrigger
                ) { _, _ in }
                .ignoresSafeArea()

                HStack(spacing: 14) {
                    SidebarView(selectedTab: $selectedTab, nav: nav)
                    detailView
                }
                .padding(16)
            }
            .coordinateSpace(name: "navSpace")
            .onPreferenceChange(NavFramesPreferenceKey.self) { frames in
                MainActor.assumeIsolated {
                    nav.itemFrames = frames
                }
            }
            .preferredColorScheme(.dark)
            .frame(minWidth: 820, minHeight: 640)
            .onAppear {
                randomizeShader()
                nav.contextProvider = {
                    NavContext(
                        selectedTab: selectedTab,
                        manager: manager,
                        activeBgCategoryTab: activeBgCategoryTab,
                        bgSearchQuery: bgSearchQuery,
                        backgroundId: backgroundId,
                        filteredBgItems: filteredBackgroundItems,
                        bgBlur: bgBlur,
                        bgDim: bgDim,
                        bgSpeedSec: bgSpeedSec,
                        selectTab: { tab in
                            withAnimation(.easeOut(duration: 0.14)) {
                                selectedTab = tab
                            }
                            if tab != .atmosphere {
                                isSearchFieldFocused = false
                            }
                        },
                        focusSearchField: { focused in
                            isSearchFieldFocused = focused
                        },
                        setSearchQuery: { query in
                            bgSearchQuery = query
                        },
                        setBgCategoryTab: { cat in
                            activeBgCategoryTab = cat
                        },
                        selectBackground: { id in
                            backgroundId = id
                            cycleTrigger += 1
                        },
                        advanceBackground: advanceBackground,
                        randomizeBackground: randomizeBackground,
                        adjustBlur: { bgBlur = $0 },
                        adjustDim: { bgDim = $0 },
                        adjustSpeed: { bgSpeedSec = $0 },
                        scrollTo: { id in
                            withAnimation(.easeOut(duration: 0.12)) {
                                scrollProxy.scrollTo(id, anchor: .center)
                            }
                        }
                    )
                }
                nav.startMonitoring()
            }
            .onDisappear {
                nav.stopMonitoring()
            }
            .onReceive(shaderRotationTimer) { _ in
                randomizeShader()
            }
            .onChange(of: isSearchFieldFocused) { _, focused in
                if focused {
                    nav.focusedId = NavFocusID.bgSearch
                }
            }
        }
    }

    private var detailView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HeaderCardView(manager: manager, nav: nav)

                switch selectedTab {
                case .overview:
                    OverviewSectionView(manager: manager, nav: nav) { targetTab in
                        withAnimation(.easeOut(duration: 0.14)) {
                            selectedTab = targetTab
                        }
                    }
                case .sound:
                    EqSectionView(manager: manager, nav: nav)
                case .gestures:
                    GesturesSectionView(manager: manager, nav: nav)
                case .atmosphere:
                    AtmosphereSectionView(
                        backgroundId: $backgroundId,
                        bgBlur: $bgBlur,
                        bgDim: $bgDim,
                        bgSpeedSec: $bgSpeedSec,
                        activeBgCategoryTab: $activeBgCategoryTab,
                        bgSearchQuery: $bgSearchQuery,
                        cycleTrigger: $cycleTrigger,
                        nav: nav,
                        isSearchFieldFocused: $isSearchFieldFocused,
                        onAdvance: advanceBackground,
                        onRandomize: randomizeBackground
                    )
                case .settings:
                    SettingsSectionView(manager: manager, nav: nav)
                }

                FooterInfoView(manager: manager, nav: nav)
            }
            .padding(4)
        }
        .scrollIndicators(.hidden)
    }

    private func randomizeShader() {
        let shaders = BinauralBackgroundCatalog.items(in: .shaders)
        let candidates = shaders.filter { $0.id != backgroundId }
        guard let pick = (candidates.isEmpty ? shaders : candidates).randomElement() else { return }
        backgroundId = pick.id
        activeBgCategoryTab = .shaders
        cycleTrigger += 1
    }

    private func randomizeBackground() {
        let pick = BinauralBackgroundCatalog.randomPoolItem()
        backgroundId = pick.id
        activeBgCategoryTab = pick.category
        cycleTrigger += 1
    }

    private func advanceBackground() {
        if activeBackgroundItem.category == .shaders {
            backgroundId = BinauralBackgroundCatalog.nextShaderId(after: backgroundId)
            activeBgCategoryTab = .shaders
        }
        cycleTrigger += 1
    }
}

// MARK: - Sidebar

private struct SidebarView: View {
    @Binding var selectedTab: BudsTab
    @ObservedObject var nav: KeyboardNavController

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "waveform.circle.fill")
                    .font(.title2)
                    .foregroundStyle(BinauralPalette.accentRed)
                VStack(alignment: .leading, spacing: 1) {
                    Text("REDMI BUDS")
                        .font(.caption.bold())
                        .tracking(1.2)
                        .foregroundStyle(.white)
                    Text("6 PLAY • PRO UI")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.55))
                }
            }
            .padding(.horizontal, 10)
            .padding(.top, 8)
            .padding(.bottom, 6)

            ForEach(BudsTab.allCases) { tab in
                let isSelected = selectedTab == tab
                let focusId = NavFocusID.sidebar(tab)
                Button {
                    withAnimation(.easeOut(duration: 0.14)) {
                        selectedTab = tab
                    }
                } label: {
                    HStack(spacing: 10) {
                        Image(systemName: tab.icon)
                            .frame(width: 18)
                            .foregroundStyle(isSelected ? BinauralPalette.accentRed : .white.opacity(0.7))
                        Text(tab.rawValue)
                            .font(.subheadline.weight(isSelected ? .semibold : .regular))
                            .foregroundStyle(.white)
                        Spacer()
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .background(
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(isSelected ? BinauralPalette.accentRed.opacity(0.22) : Color.clear)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .strokeBorder(isSelected ? BinauralPalette.accentRed.opacity(0.55) : Color.clear, lineWidth: 1)
                    )
                    .keyboardFocusRing(isFocused: nav.isFocused(focusId), cornerRadius: 10)
                    .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                }
                .buttonStyle(.plain)
                .id(focusId)
            }

            Spacer()
        }
        .padding(12)
        .frame(width: 215)
        .liquidGlassPanel(cornerRadius: 18)
    }
}

// MARK: - Header & Overview

private struct HeaderCardView: View {
    @ObservedObject var manager: BudsManager
    @ObservedObject var nav: KeyboardNavController

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(manager.isConnected ? BinauralPalette.accentRed.opacity(0.24) : Color.white.opacity(0.08))
                    .frame(width: 52, height: 52)
                    .overlay(
                        Circle()
                            .strokeBorder(manager.isConnected ? BinauralPalette.accentRed.opacity(0.7) : Color.white.opacity(0.15), lineWidth: 1.2)
                    )
                Image(systemName: "earbuds")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(manager.isConnected ? BinauralPalette.accentRed : .white.opacity(0.6))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(manager.deviceName)
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                HStack(spacing: 8) {
                    Circle()
                        .fill(manager.isConnected ? BinauralPalette.accentGreen : BinauralPalette.accentOrange)
                        .frame(width: 8, height: 8)
                        .shadow(color: manager.isConnected ? BinauralPalette.accentGreen.opacity(0.8) : .clear, radius: 4)
                    Text(manager.statusText)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.72))
                }
            }

            Spacer()

            HStack(spacing: 8) {
                if !manager.isConnected {
                    Button {
                        manager.connectAndSync()
                    } label: {
                        Label("Conectar", systemImage: "arrow.clockwise")
                            .padding(.horizontal, 6)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(BinauralPalette.accentRed)
                    .disabled(manager.isConnecting)
                    .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.headerAction), cornerRadius: 8)
                    .id(NavFocusID.headerAction)
                }

                if manager.isConnected {
                    Button("Desconectar") {
                        manager.disconnectBluetooth()
                    }
                    .buttonStyle(.bordered)
                    .tint(.white.opacity(0.75))
                    .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.headerAction), cornerRadius: 8)
                    .id(NavFocusID.headerAction)
                }
            }
        }
        .padding(16)
        .liquidGlassPanel(cornerRadius: 16)
    }
}

private struct OverviewSectionView: View {
    @ObservedObject var manager: BudsManager
    @ObservedObject var nav: KeyboardNavController
    let onSelectTab: (BudsTab) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Bateria")
                    .font(.headline)
                    .foregroundStyle(.white)

                HStack(spacing: 12) {
                    BatteryCard(title: "Esquerdo (E)", icon: "earbuds", level: manager.leftBattery)
                    BatteryCard(title: "Direito (D)", icon: "earbuds", level: manager.rightBattery)
                    BatteryCard(title: "Case", icon: "earbuds.case", level: manager.caseBattery)
                }

                Text("A case reporta porcentagem quando pelo menos 1 fone está encaixado dentro dela com a tampa aberta.")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.55))
            }

            VStack(alignment: .leading, spacing: 10) {
                Text("Resumo Rápido")
                    .font(.headline)
                    .foregroundStyle(.white)

                HStack(spacing: 12) {
                    Button {
                        onSelectTab(.sound)
                    } label: {
                        QuickStatCard(title: "EQ Ativo", value: manager.selectedEq.title, highlight: true)
                            .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.overviewEq), cornerRadius: 12)
                    }
                    .buttonStyle(.plain)
                    .id(NavFocusID.overviewEq)

                    Button {
                        if manager.isConnected {
                            manager.setLowLatency(!manager.lowLatencyEnabled)
                        }
                    } label: {
                        QuickStatCard(title: "Baixa Latência", value: manager.lowLatencyEnabled ? "Ativada" : "Desativada", highlight: manager.lowLatencyEnabled)
                            .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.overviewLatency), cornerRadius: 12)
                    }
                    .buttonStyle(.plain)
                    .id(NavFocusID.overviewLatency)

                    Button {
                        onSelectTab(.settings)
                    } label: {
                        QuickStatCard(title: "Entrada de Áudio", value: manager.currentInputMic, highlight: false)
                            .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.overviewMic), cornerRadius: 12)
                    }
                    .buttonStyle(.plain)
                    .id(NavFocusID.overviewMic)
                }
            }
        }
    }
}

// MARK: - EQ & Gestures

private struct EqSectionView: View {
    @ObservedObject var manager: BudsManager
    @ObservedObject var nav: KeyboardNavController

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Equilíbrio de Som (EQ no Chip)")
                .font(.headline)
                .foregroundStyle(.white)
            Text("Os ajustes são gravados diretamente na memória do Redmi Buds 6 Play via RCSP.")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.6))

            VStack(spacing: 8) {
                ForEach(EqPreset.allCases) { preset in
                    let isSelected = manager.selectedEq == preset
                    let focusId = NavFocusID.eq(preset)
                    Button {
                        manager.setEqPreset(preset)
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: preset.icon)
                                .frame(width: 24)
                                .foregroundStyle(isSelected ? BinauralPalette.accentRed : .white.opacity(0.65))

                            VStack(alignment: .leading, spacing: 2) {
                                Text(preset.title)
                                    .font(.body.weight(isSelected ? .semibold : .regular))
                                    .foregroundStyle(.white)
                                Text(preset.subtitle)
                                    .font(.caption)
                                    .foregroundStyle(.white.opacity(0.6))
                            }

                            Spacer()

                            if isSelected {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(BinauralPalette.accentRed)
                            }
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 11)
                        .liquidGlassCard(cornerRadius: 12, isSelected: isSelected)
                        .keyboardFocusRing(isFocused: nav.isFocused(focusId), cornerRadius: 12)
                        .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .disabled(!manager.isConnected)
                    .id(focusId)
                }
            }
        }
    }
}

private struct GesturesSectionView: View {
    @ObservedObject var manager: BudsManager
    @ObservedObject var nav: KeyboardNavController
    private let gestureOrder: [GestureType] = [.doubleTap, .tripleTap, .longPress, .singleTap]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Configuração de Gestos")
                        .font(.headline)
                        .foregroundStyle(.white)
                    Text("Defina ações independentes para o fone esquerdo (E) e direito (D).")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.6))
                }
                Spacer()
                if nav.editingGesture != nil {
                    Text("Editando: ↑↓←→ trocar • Enter salvar • Esc cancelar")
                        .font(.caption2.weight(.medium))
                        .foregroundStyle(BinauralPalette.accentRed)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(BinauralPalette.accentRed.opacity(0.18)))
                }
            }

            VStack(spacing: 10) {
                ForEach(gestureOrder) { gType in
                    let pair = manager.gestures[gType] ?? (.unassigned, .unassigned)
                    let leftId = NavFocusID.gesture(gType, isLeft: true)
                    let rightId = NavFocusID.gesture(gType, isLeft: false)
                    HStack {
                        Text(gType.title)
                            .frame(width: 145, alignment: .leading)
                            .font(.body.weight(.medium))
                            .foregroundStyle(.white)

                        Spacer()

                        Picker("E", selection: Binding(
                            get: { nav.previewAction(for: gType, isLeft: true, fallback: pair.left) },
                            set: { manager.setGesture(gType, isLeft: true, action: $0) }
                        )) {
                            ForEach(GestureAction.allCases) { act in
                                Text(act.title).tag(act)
                            }
                        }
                        .frame(width: 165)
                        .disabled(!manager.isConnected)
                        .padding(2)
                        .keyboardFocusRing(
                            isFocused: nav.isFocused(leftId),
                            isEditing: nav.isEditing(gType, isLeft: true),
                            cornerRadius: 8
                        )
                        .id(leftId)

                        Picker("D", selection: Binding(
                            get: { nav.previewAction(for: gType, isLeft: false, fallback: pair.right) },
                            set: { manager.setGesture(gType, isLeft: false, action: $0) }
                        )) {
                            ForEach(GestureAction.allCases) { act in
                                Text(act.title).tag(act)
                            }
                        }
                        .frame(width: 165)
                        .disabled(!manager.isConnected)
                        .padding(2)
                        .keyboardFocusRing(
                            isFocused: nav.isFocused(rightId),
                            isEditing: nav.isEditing(gType, isLeft: false),
                            cornerRadius: 8
                        )
                        .id(rightId)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .liquidGlassCard(cornerRadius: 12)
                }
            }
        }
    }
}

// MARK: - Atmosphere (Isolated from BudsManager & Sliders)

private struct AtmosphereSectionView: View {
    @Binding var backgroundId: String
    @Binding var bgBlur: Double
    @Binding var bgDim: Double
    @Binding var bgSpeedSec: Double
    @Binding var activeBgCategoryTab: BinauralBgCategory
    @Binding var bgSearchQuery: String
    @Binding var cycleTrigger: Int
    @ObservedObject var nav: KeyboardNavController
    var isSearchFieldFocused: FocusState<Bool>.Binding
    let onAdvance: () -> Void
    let onRandomize: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("Shaders & Backgrounds (Binaural Pro)")
                        .font(.headline)
                        .foregroundStyle(.white)
                    Text("37 shaders WebGL/OGL/Three.js + rotação automática + 5 galerias + 4 modos.")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.6))
                }
                Spacer()
                HStack(spacing: 8) {
                    Button(action: onAdvance) {
                        Label("Avançar", systemImage: "forward.end.fill")
                    }
                    .buttonStyle(.bordered)
                    .tint(.white.opacity(0.8))
                    .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.bgAdvance), cornerRadius: 8)
                    .id(NavFocusID.bgAdvance)

                    Button(action: onRandomize) {
                        Label("Sortear Agora", systemImage: "shuffle")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(BinauralPalette.accentRed)
                    .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.bgRandomize), cornerRadius: 8)
                    .id(NavFocusID.bgRandomize)
                }
            }

            AtmosphereGridView(
                backgroundId: $backgroundId,
                activeBgCategoryTab: $activeBgCategoryTab,
                bgSearchQuery: $bgSearchQuery,
                cycleTrigger: $cycleTrigger,
                nav: nav,
                isSearchFieldFocused: isSearchFieldFocused
            )

            AtmosphereSlidersCard(
                bgBlur: $bgBlur,
                bgDim: $bgDim,
                bgSpeedSec: $bgSpeedSec,
                nav: nav
            )
        }
    }
}

private struct AtmosphereGridView: View {
    @Binding var backgroundId: String
    @Binding var activeBgCategoryTab: BinauralBgCategory
    @Binding var bgSearchQuery: String
    @Binding var cycleTrigger: Int
    @ObservedObject var nav: KeyboardNavController
    var isSearchFieldFocused: FocusState<Bool>.Binding

    private static let categoryCounts: [BinauralBgCategory: Int] = {
        Dictionary(uniqueKeysWithValues: BinauralBgCategory.allCases.map { ($0, BinauralBackgroundCatalog.items(in: $0).count) })
    }()

    private static let gridColumns = [GridItem(.adaptive(minimum: 175), spacing: 10)]

    private var filteredItems: [BinauralBackgroundItem] {
        let query = bgSearchQuery.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if query.isEmpty {
            return BinauralBackgroundCatalog.items(in: activeBgCategoryTab)
        }
        return BinauralBackgroundCatalog.all.filter {
            $0.name.lowercased().contains(query)
                || $0.id.lowercased().contains(query)
                || $0.desc.lowercased().contains(query)
        }
    }

    var body: some View {
        let items = filteredItems
        let hasQuery = !bgSearchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty

        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                ForEach(BinauralBgCategory.allCases) { cat in
                    let isSelected = activeBgCategoryTab == cat && !hasQuery
                    let count = Self.categoryCounts[cat] ?? 0
                    let focusId = NavFocusID.bgTab(cat)
                    Button {
                        bgSearchQuery = ""
                        activeBgCategoryTab = cat
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: cat.systemImage)
                                .font(.caption)
                            Text(cat.title)
                                .font(.subheadline.weight(isSelected ? .semibold : .regular))
                            Text("\(count)")
                                .font(.caption2.monospacedDigit())
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Capsule().fill(Color.white.opacity(isSelected ? 0.22 : 0.1)))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .liquidGlassCard(cornerRadius: 10, isSelected: isSelected)
                        .keyboardFocusRing(isFocused: nav.isFocused(focusId), cornerRadius: 10)
                    }
                    .buttonStyle(.plain)
                    .id(focusId)
                }

                Spacer()

                HStack(spacing: 6) {
                    Image(systemName: "magnifyingglass")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.5))
                    TextField("Filtrar shader ou tema...", text: $bgSearchQuery)
                        .textFieldStyle(.plain)
                        .font(.subheadline)
                        .foregroundStyle(.white)
                        .frame(width: 175)
                        .focused(isSearchFieldFocused)
                    if !bgSearchQuery.isEmpty {
                        Button {
                            bgSearchQuery = ""
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.55))
                        }
                        .buttonStyle(.plain)
                        .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.bgClear), cornerRadius: 8)
                        .id(NavFocusID.bgClear)
                    }
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 7)
                .liquidGlassCard(cornerRadius: 10)
                .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.bgSearch), cornerRadius: 10)
                .id(NavFocusID.bgSearch)
            }

            if items.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .font(.title2)
                        .foregroundStyle(.white.opacity(0.4))
                    Text("Nenhuma atmosfera encontrada")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.6))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 36)
                .liquidGlassCard(cornerRadius: 14)
            } else {
                LazyVGrid(columns: Self.gridColumns, spacing: 10) {
                    ForEach(items) { item in
                        let isSelected = (backgroundId == item.id) || (backgroundId == "acidsquares" && item.id == "ancidsquares")
                        let focusId = NavFocusID.bgItem(item.id)
                        AtmosphereItemCard(
                            item: item,
                            isSelected: isSelected,
                            isFocused: nav.isFocused(focusId)
                        ) {
                            backgroundId = item.id
                            cycleTrigger += 1
                        }
                        .navFrame(focusId)
                        .id(focusId)
                    }
                }
            }
        }
    }
}

private struct AtmosphereItemCard: View {
    let item: BinauralBackgroundItem
    let isSelected: Bool
    var isFocused: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Text(item.emoji)
                    .font(.title3)
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.name)
                        .font(.subheadline.weight(isSelected ? .semibold : .medium))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                    Text(item.desc)
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.58))
                        .lineLimit(1)
                }
                Spacer(minLength: 4)
                Circle()
                    .fill(isSelected ? BinauralPalette.accentRed : Color.white.opacity(0.16))
                    .frame(width: 8, height: 8)
            }
            .padding(.horizontal, 11)
            .padding(.vertical, 9)
            .liquidGlassCard(cornerRadius: 12, isSelected: isSelected)
            .keyboardFocusRing(isFocused: isFocused, cornerRadius: 12)
            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

private struct AtmosphereSlidersCard: View {
    @Binding var bgBlur: Double
    @Binding var bgDim: Double
    @Binding var bgSpeedSec: Double
    @ObservedObject var nav: KeyboardNavController

    var body: some View {
        VStack(spacing: 12) {
            AtmosphereSliderRow(
                title: "Desfoque (Blur)",
                icon: "drop.fill",
                valueText: "\(Int(bgBlur.rounded())) px",
                value: $bgBlur,
                range: 0...25,
                step: 1,
                isFocused: nav.isFocused(NavFocusID.bgSliderBlur)
            )
            .id(NavFocusID.bgSliderBlur)
            Divider().overlay(Color.white.opacity(0.08))
            AtmosphereSliderRow(
                title: "Escurecimento",
                icon: "moon.fill",
                valueText: "\(Int(bgDim.rounded()))%",
                value: $bgDim,
                range: 0...90,
                step: 1,
                isFocused: nav.isFocused(NavFocusID.bgSliderDim)
            )
            .id(NavFocusID.bgSliderDim)
            Divider().overlay(Color.white.opacity(0.08))
            AtmosphereSliderRow(
                title: "Rotação Automática",
                icon: "timer",
                valueText: "\(Int(bgSpeedSec.rounded()))s",
                value: $bgSpeedSec,
                range: 5...200,
                step: 1,
                isFocused: nav.isFocused(NavFocusID.bgSliderSpeed)
            )
            .id(NavFocusID.bgSliderSpeed)
        }
        .padding(14)
        .liquidGlassPanel(cornerRadius: 14)
    }
}

// MARK: - Settings & About

private struct SettingsSectionView: View {
    @ObservedObject var manager: BudsManager
    @ObservedObject var nav: KeyboardNavController

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Configurações Adicionais")
                    .font(.headline)
                    .foregroundStyle(.white)

                VStack(spacing: 0) {
                    Toggle(isOn: Binding(
                        get: { manager.lowLatencyEnabled },
                        set: { manager.setLowLatency($0) }
                    )) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Baixa latência (Modo Jogo)")
                                .font(.body)
                                .foregroundStyle(.white)
                            Text("Sincroniza áudio e vídeo para menor atraso")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.6))
                        }
                    }
                    .tint(BinauralPalette.accentRed)
                    .disabled(!manager.isConnected)
                    .padding(14)
                    .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.settingsLatency), cornerRadius: 12)
                    .id(NavFocusID.settingsLatency)

                    Divider().overlay(Color.white.opacity(0.1))

                    Toggle(isOn: $manager.protectHdAudio) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Proteção Áudio HD (Travar Microfone do Mac)")
                                .font(.body)
                                .foregroundStyle(.white)
                            Text("Entrada atual: \(manager.currentInputMic) — evita queda para HFP 16 kHz mono")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.6))
                        }
                    }
                    .tint(BinauralPalette.accentRed)
                    .padding(14)
                    .keyboardFocusRing(isFocused: nav.isFocused(NavFocusID.settingsHdAudio), cornerRadius: 12)
                    .id(NavFocusID.settingsHdAudio)
                }
                .liquidGlassPanel(cornerRadius: 14)
            }

            VStack(alignment: .leading, spacing: 10) {
                Text("Sobre os Fones & Guia Rápido")
                    .font(.headline)
                    .foregroundStyle(.white)

                VStack(alignment: .leading, spacing: 8) {
                    InfoRow(label: "Modelo", value: "M2420E1 (Redmi Buds 6 Play)")
                    Divider().overlay(Color.white.opacity(0.08))
                    InfoRow(label: "Versão do Firmware", value: manager.firmwareVersion)
                    Divider().overlay(Color.white.opacity(0.08))
                    InfoRow(label: "Endereço MAC", value: manager.macAddress)
                    Divider().overlay(Color.white.opacity(0.08))
                    InfoRow(label: "USB / BT ID", value: manager.vidPidText)
                    Divider().overlay(Color.white.opacity(0.08))
                    InfoRow(label: "LED da Case (USB-C)", value: "Branco fixo = carregando · Apagado = 100%")
                    Divider().overlay(Color.white.opacity(0.08))
                    InfoRow(label: "Carregamento Rápido", value: "10 min na case = até 3 h (case >= 35%)")
                }
                .padding(14)
                .liquidGlassPanel(cornerRadius: 14)
            }
        }
    }
}

private struct FooterInfoView: View {
    @ObservedObject var manager: BudsManager
    @ObservedObject var nav: KeyboardNavController

    var body: some View {
        HStack {
            Text("Firmware: \(manager.firmwareVersion)  •  MAC: \(manager.macAddress)")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.5))
            Spacer()
            if nav.isActive {
                Text(nav.editingGesture != nil
                     ? "↑↓←→ escolher  •  Enter salvar  •  Esc cancelar"
                     : "↑↓←→ navegar  •  Enter confirmar  •  Esc voltar")
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.52))
            } else if !manager.lastLog.isEmpty {
                Text(manager.lastLog)
                    .font(.caption)
                    .foregroundStyle(BinauralPalette.accentRed.opacity(0.9))
            }
        }
        .padding(.top, 4)
    }
}

// MARK: - Reusable Cards

private struct QuickStatCard: View {
    let title: String
    let value: String
    let highlight: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.6))
            Text(value)
                .font(.body.weight(.semibold))
                .foregroundStyle(highlight ? BinauralPalette.accentRed : .white)
                .lineLimit(1)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .liquidGlassCard(cornerRadius: 12)
    }
}

private struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundStyle(.white.opacity(0.6))
            Spacer()
            Text(value)
                .fontWeight(.medium)
                .foregroundStyle(.white)
        }
        .font(.subheadline)
    }
}

private struct BatteryCard: View {
    let title: String
    let icon: String
    let level: BatteryLevel?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundStyle(.white.opacity(0.7))
                Text(title)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.white.opacity(0.7))
                Spacer()
                if level?.charging == true {
                    Image(systemName: "bolt.fill")
                        .font(.caption)
                        .foregroundStyle(BinauralPalette.accentGreen)
                }
            }

            if let level {
                Text("\(level.percent)%")
                    .font(.title2.bold().monospacedDigit())
                    .foregroundStyle(.white)
                ProgressView(value: Double(level.percent), total: 100)
                    .tint(level.percent <= 20 ? BinauralPalette.accentRed : BinauralPalette.accentGreen)
            } else {
                Text("—")
                    .font(.title2.bold())
                    .foregroundStyle(.white.opacity(0.45))
                ProgressView(value: 0, total: 100)
                    .opacity(0.25)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity)
        .liquidGlassCard(cornerRadius: 14)
    }
}

private struct AtmosphereSliderRow: View {
    let title: String
    let icon: String
    let valueText: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    let step: Double
    var isFocused: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Label(title, systemImage: icon)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white)
                Spacer()
                Text(valueText)
                    .font(.subheadline.bold().monospacedDigit())
                    .foregroundStyle(BinauralPalette.accentRed)
            }
            Slider(value: $value, in: range, step: step)
                .tint(BinauralPalette.accentRed)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 4)
        .keyboardFocusRing(isFocused: isFocused, cornerRadius: 10)
    }
}
