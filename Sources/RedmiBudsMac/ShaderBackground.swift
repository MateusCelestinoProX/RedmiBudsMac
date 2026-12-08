import SwiftUI
import WebKit
import AppKit

enum BinauralBgCategory: String, CaseIterable, Identifiable {
    case shaders
    case galleries
    case modes

    var id: String { rawValue }

    var title: String {
        switch self {
        case .shaders: return "Shaders"
        case .galleries: return "Galerias"
        case .modes: return "Modos"
        }
    }

    var systemImage: String {
        switch self {
        case .shaders: return "sparkles"
        case .galleries: return "photo.on.rectangle.angled"
        case .modes: return "shuffle"
        }
    }
}

struct BinauralBackgroundItem: Identifiable, Hashable {
    let id: String
    let name: String
    let desc: String
    let emoji: String
    let category: BinauralBgCategory
}

enum BinauralBackgroundCatalog {
    static let all: [BinauralBackgroundItem] = [
        // 37 Shaders WebGL/OGL/Three.js do Binaural Pro
        BinauralBackgroundItem(id: "strands", name: "Strands", desc: "Fibras líquidas em vidro", emoji: "🧬", category: .shaders),
        BinauralBackgroundItem(id: "siderays", name: "Side Rays", desc: "Feixes volumétricos laterais", emoji: "🔦", category: .shaders),
        BinauralBackgroundItem(id: "plasmawave", name: "Plasma Wave", desc: "Ondas de plasma fluidas", emoji: "🌊", category: .shaders),
        BinauralBackgroundItem(id: "ferrofluid", name: "Ferrofluid", desc: "Fluido magnético escuro", emoji: "🧲", category: .shaders),
        BinauralBackgroundItem(id: "softaurora", name: "Soft Aurora", desc: "Aurora suave Perlin 3D", emoji: "🌌", category: .shaders),
        BinauralBackgroundItem(id: "particles", name: "Particles 3D", desc: "Nuvem de pontos 3D", emoji: "✨", category: .shaders),
        BinauralBackgroundItem(id: "ghostfibers", name: "Ghost Fibers", desc: "Ondas luminosas espectrais", emoji: "👻", category: .shaders),
        BinauralBackgroundItem(id: "dither", name: "Dither Retro", desc: "Matriz Bayer 4x4 retrô", emoji: "👾", category: .shaders),
        BinauralBackgroundItem(id: "darkveil", name: "Dark Veil", desc: "Véu sombrio orgânico", emoji: "🌑", category: .shaders),
        BinauralBackgroundItem(id: "webthreads", name: "Web Threads", desc: "Teias conectivas dinâmicas", emoji: "🕸️", category: .shaders),
        BinauralBackgroundItem(id: "topography", name: "Topography", desc: "Curvas de nível animadas", emoji: "🗺️", category: .shaders),
        BinauralBackgroundItem(id: "balatro", name: "Balatro", desc: "Vórtice hipnótico swirl", emoji: "🌀", category: .shaders),
        BinauralBackgroundItem(id: "faultyterminal", name: "Faulty Terminal", desc: "Terminal CRT com falhas", emoji: "📟", category: .shaders),
        BinauralBackgroundItem(id: "morphslider", name: "Morph Slider", desc: "Formas em metamorfose", emoji: "🫧", category: .shaders),
        BinauralBackgroundItem(id: "antigravity", name: "Antigravity", desc: "Campo de levitação estelar", emoji: "🪐", category: .shaders),
        BinauralBackgroundItem(id: "aurora", name: "Aurora Boreal", desc: "Cortinas aurorais intensas", emoji: "🌠", category: .shaders),
        BinauralBackgroundItem(id: "letterglitch", name: "Letter Glitch", desc: "Chuva digital de glifos", emoji: "💻", category: .shaders),
        BinauralBackgroundItem(id: "plasma", name: "Plasma", desc: "Interferência clássica de plasma", emoji: "⚡", category: .shaders),
        BinauralBackgroundItem(id: "liquidether", name: "Liquid Ether", desc: "Éter líquido distorcido", emoji: "💧", category: .shaders),
        BinauralBackgroundItem(id: "orb", name: "Orb", desc: "Esfera de energia pulsante", emoji: "🔮", category: .shaders),
        BinauralBackgroundItem(id: "prism", name: "Prism", desc: "Refração prismática pura", emoji: "🔺", category: .shaders),
        BinauralBackgroundItem(id: "prismaticburst", name: "Prismatic Burst", desc: "Explosão radial prismática", emoji: "💥", category: .shaders),
        BinauralBackgroundItem(id: "lightning", name: "Lightning", desc: "Descargas elétricas dinâmicas", emoji: "🌩️", category: .shaders),
        BinauralBackgroundItem(id: "evileye", name: "Evil Eye", desc: "Íris hipnótica sagrada", emoji: "👁️", category: .shaders),
        BinauralBackgroundItem(id: "beams", name: "Beams", desc: "Colunas verticais de luz", emoji: "🪩", category: .shaders),
        BinauralBackgroundItem(id: "floatinglines", name: "Floating Lines", desc: "Linhas flutuantes suaves", emoji: "〰️", category: .shaders),
        BinauralBackgroundItem(id: "silk", name: "Silk", desc: "Tecido de seda ondulante", emoji: "🧣", category: .shaders),
        BinauralBackgroundItem(id: "radar", name: "Radar", desc: "Varredura tática circular", emoji: "📡", category: .shaders),
        BinauralBackgroundItem(id: "ripplegrid", name: "Ripple Grid", desc: "Grade com ondas de impacto", emoji: "🌐", category: .shaders),
        BinauralBackgroundItem(id: "pixelblast", name: "Pixel Blast", desc: "Explosão matricial em pixels", emoji: "🟩", category: .shaders),
        BinauralBackgroundItem(id: "magicrings", name: "Magic Rings", desc: "Anéis concêntricos arcanos", emoji: "💍", category: .shaders),
        BinauralBackgroundItem(id: "gridscan", name: "Grid Scan", desc: "Grade cibernética com scanner", emoji: "📐", category: .shaders),
        BinauralBackgroundItem(id: "liquidchrome", name: "Liquid Chrome", desc: "Cromo líquido espelhado", emoji: "🪞", category: .shaders),
        BinauralBackgroundItem(id: "linewaves", name: "Line Waves", desc: "Ondas harmônicas em linhas", emoji: "📈", category: .shaders),
        BinauralBackgroundItem(id: "ancidsquares", name: "Acid Squares", desc: "Quadrados ácidos pulsantes", emoji: "🟥", category: .shaders),
        BinauralBackgroundItem(id: "moltenmetal", name: "Molten Metal", desc: "Metal fundido incandescente", emoji: "🔥", category: .shaders),
        BinauralBackgroundItem(id: "lighttunnel", name: "Light Tunnel", desc: "Túnel de luz hiperespacial", emoji: "🕳️", category: .shaders),

        // 5 Galerias locais
        BinauralBackgroundItem(id: "red", name: "Red Sanguine", desc: "Galeria escura em vermelho", emoji: "🩸", category: .galleries),
        BinauralBackgroundItem(id: "soft", name: "Soft Minimal", desc: "Tons suaves e minimalistas", emoji: "🌫️", category: .galleries),
        BinauralBackgroundItem(id: "gym", name: "Gym Focus", desc: "Estética de treino e foco", emoji: "🏋️", category: .galleries),
        BinauralBackgroundItem(id: "motivation", name: "Motivation", desc: "Visuais de alta performance", emoji: "🚀", category: .galleries),
        BinauralBackgroundItem(id: "flowers", name: "Dark Flowers", desc: "Botânica escura contrastada", emoji: "🥀", category: .galleries),

        // Modos dinâmicos
        BinauralBackgroundItem(id: "galaxybits", name: "Galaxy Bits", desc: "Alterna todos os 37 shaders", emoji: "🌌", category: .modes),
        BinauralBackgroundItem(id: "random", name: "Aleatório Total", desc: "Mistura shaders, galerias e vídeo", emoji: "🎲", category: .modes),
        BinauralBackgroundItem(id: "video", name: "Cinema Loop", desc: "Vídeos cinemáticos em loop", emoji: "🎬", category: .modes),
        BinauralBackgroundItem(id: "api", name: "Fotos HD", desc: "Imagens aleatórias em alta definição", emoji: "🖼️", category: .modes),
    ]

    static func items(in category: BinauralBgCategory) -> [BinauralBackgroundItem] {
        all.filter { $0.category == category }
    }

    static func item(for id: String) -> BinauralBackgroundItem {
        let normalized = (id == "acidsquares") ? "ancidsquares" : id
        return all.first(where: { $0.id == normalized }) ?? all[0]
    }

    static func randomPoolItem() -> BinauralBackgroundItem {
        let pool = all.filter { $0.category == .shaders || $0.category == .galleries }
        return pool.randomElement() ?? all[0]
    }

    static func nextShaderId(after currentId: String) -> String {
        let shaders = items(in: .shaders)
        guard !shaders.isEmpty else { return "strands" }
        let normalized = (currentId == "acidsquares") ? "ancidsquares" : currentId
        if let idx = shaders.firstIndex(where: { $0.id == normalized }) {
            return shaders[(idx + 1) % shaders.count].id
        }
        return shaders[0].id
    }
}

struct ShaderBackgroundView: NSViewRepresentable {
    var categoryId: String
    var blur: Double
    var dim: Double
    var speedSec: Double
    var cycleTrigger: Int
    var onStatus: (String, String) -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(onStatus: onStatus)
    }

    final class ResizableWebView: WKWebView {
        var onValidSize: (() -> Void)?
        private var hadValidSize = false
        private var lastSize: NSSize = .zero
        private var resizeWorkItem: DispatchWorkItem?

        override func hitTest(_ point: NSPoint) -> NSView? {
            nil
        }

        override func setFrameSize(_ newSize: NSSize) {
            super.setFrameSize(newSize)
            guard newSize.width > 20, newSize.height > 20 else { return }
            if !hadValidSize {
                hadValidSize = true
                lastSize = newSize
                onValidSize?()
                return
            }
            guard abs(newSize.width - lastSize.width) >= 1 || abs(newSize.height - lastSize.height) >= 1 else {
                return
            }
            lastSize = newSize
            resizeWorkItem?.cancel()
            let item = DispatchWorkItem { [weak self] in
                self?.evaluateJavaScript("window.dispatchEvent(new Event('resize'));", completionHandler: nil)
            }
            resizeWorkItem = item
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.065, execute: item)
        }
    }

    func makeNSView(context: Context) -> ResizableWebView {
        let config = WKWebViewConfiguration()
        config.setURLSchemeHandler(context.coordinator.schemeHandler, forURLScheme: "binaural")
        config.userContentController.add(context.coordinator, name: "bgStatus")
        config.mediaTypesRequiringUserActionForPlayback = []

        let prefs = WKWebpagePreferences()
        prefs.allowsContentJavaScript = true
        config.defaultWebpagePreferences = prefs

        let webView = ResizableWebView(frame: NSRect(x: 0, y: 0, width: 920, height: 680), configuration: config)
        webView.autoresizingMask = [.width, .height]
        webView.setValue(false, forKey: "drawsBackground")
        webView.wantsLayer = true
        webView.layer?.backgroundColor = NSColor(red: 0x08 / 255.0, green: 0x03 / 255.0, blue: 0x03 / 255.0, alpha: 1.0).cgColor
        webView.navigationDelegate = context.coordinator
        webView.onValidSize = { [weak coordinator = context.coordinator] in
            coordinator?.retriggerOnResize()
        }

        context.coordinator.attach(webView: webView)
        context.coordinator.pendingCategory = categoryId
        context.coordinator.pendingBlur = blur
        context.coordinator.pendingDim = dim
        context.coordinator.pendingSpeed = speedSec

        if let url = URL(string: "binaural://app/bg-engine.html") {
            webView.load(URLRequest(url: url))
        }
        return webView
    }

    func updateNSView(_ nsView: ResizableWebView, context: Context) {
        context.coordinator.onStatus = onStatus
        context.coordinator.apply(
            categoryId: categoryId,
            blur: blur,
            dim: dim,
            speedSec: speedSec,
            cycleTrigger: cycleTrigger
        )
    }

    static func dismantleNSView(_ nsView: ResizableWebView, coordinator: Coordinator) {
        coordinator.teardown(webView: nsView)
    }

    final class BinauralSchemeHandler: NSObject, WKURLSchemeHandler {
        private let lock = NSLock()
        private var stoppedTasks = Set<ObjectIdentifier>()
        private var assetCache: [String: Data] = [:]

        private let baseDir: URL? = {
            let fm = FileManager.default
            let candidates: [URL?] = [
                Bundle.main.url(forResource: "BinauralBg", withExtension: nil),
                Bundle.module.url(forResource: "bg-engine", withExtension: "html", subdirectory: "BinauralBg")?.deletingLastPathComponent(),
                Bundle.module.url(forResource: "bg-engine", withExtension: "html", subdirectory: "Resources/BinauralBg")?.deletingLastPathComponent(),
                Bundle.main.resourceURL?.appendingPathComponent("BinauralBg"),
                Bundle.module.resourceURL?.appendingPathComponent("BinauralBg")
            ]
            for case let url? in candidates {
                if fm.fileExists(atPath: url.appendingPathComponent("bg-engine.html").path) {
                    return url
                }
            }
            return nil
        }()

        func webView(_ webView: WKWebView, start urlSchemeTask: WKURLSchemeTask) {
            let taskKey = ObjectIdentifier(urlSchemeTask as AnyObject)
            guard let reqURL = urlSchemeTask.request.url,
                  let baseDir else {
                urlSchemeTask.didFailWithError(NSError(domain: "BinauralScheme", code: 404))
                return
            }

            var relPath = reqURL.path
            while relPath.hasPrefix("/") { relPath.removeFirst() }
            if relPath.isEmpty { relPath = "bg-engine.html" }

            let fileURL = baseDir.appendingPathComponent(relPath).standardizedFileURL
            let rootStd = baseDir.standardizedFileURL
            guard fileURL.path.hasPrefix(rootStd.path) else {
                guard !isStopped(taskKey) else { return }
                let resp = HTTPURLResponse(url: reqURL, statusCode: 404, httpVersion: "HTTP/1.1", headerFields: [
                    "Access-Control-Allow-Origin": "*"
                ])!
                urlSchemeTask.didReceive(resp)
                urlSchemeTask.didReceive(Data())
                urlSchemeTask.didFinish()
                return
            }

            let ext = fileURL.pathExtension.lowercased()
            let isCacheableTextAsset = (ext == "html" || ext == "js" || ext == "mjs" || ext == "css")
            var cachedData: Data?
            if isCacheableTextAsset {
                lock.lock()
                cachedData = assetCache[relPath]
                lock.unlock()
            }

            guard let data = cachedData ?? (try? Data(contentsOf: fileURL)) else {
                guard !isStopped(taskKey) else { return }
                let resp = HTTPURLResponse(url: reqURL, statusCode: 404, httpVersion: "HTTP/1.1", headerFields: [
                    "Access-Control-Allow-Origin": "*"
                ])!
                urlSchemeTask.didReceive(resp)
                urlSchemeTask.didReceive(Data())
                urlSchemeTask.didFinish()
                return
            }

            if isCacheableTextAsset, cachedData == nil {
                lock.lock()
                assetCache[relPath] = data
                lock.unlock()
            }
            let mime: String
            switch ext {
            case "html": mime = "text/html; charset=utf-8"
            case "js", "mjs": mime = "application/javascript; charset=utf-8"
            case "css": mime = "text/css; charset=utf-8"
            case "jpg", "jpeg": mime = "image/jpeg"
            case "png": mime = "image/png"
            case "webp": mime = "image/webp"
            case "svg": mime = "image/svg+xml"
            case "json": mime = "application/json; charset=utf-8"
            default: mime = "application/octet-stream"
            }

            guard !isStopped(taskKey) else { return }
            let resp = HTTPURLResponse(
                url: reqURL,
                statusCode: 200,
                httpVersion: "HTTP/1.1",
                headerFields: [
                    "Content-Type": mime,
                    "Content-Length": "\(data.count)",
                    "Access-Control-Allow-Origin": "*",
                    "Cache-Control": "max-age=3600"
                ]
            )!
            urlSchemeTask.didReceive(resp)
            urlSchemeTask.didReceive(data)
            urlSchemeTask.didFinish()
        }

        func webView(_ webView: WKWebView, stop urlSchemeTask: WKURLSchemeTask) {
            let taskKey = ObjectIdentifier(urlSchemeTask as AnyObject)
            lock.lock()
            stoppedTasks.insert(taskKey)
            lock.unlock()
        }

        private func isStopped(_ key: ObjectIdentifier) -> Bool {
            lock.lock()
            defer { lock.unlock() }
            return stoppedTasks.remove(key) != nil
        }
    }

    final class Coordinator: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
        let schemeHandler = BinauralSchemeHandler()
        weak var webView: WKWebView?
        var onStatus: (String, String) -> Void

        var pendingCategory: String = "strands"
        var pendingBlur: Double = 0
        var pendingDim: Double = 30
        var pendingSpeed: Double = 10
        private var lastCycleTrigger: Int = 0
        private var lastPushedCategory: String?
        private var lastSentBlur: Double?
        private var lastSentDim: Double?
        private var lastSentSpeed: Double?
        private var isLoaded = false
        private var isEngineReady = false
        private var mouseMonitor: Any?
        private var lifecycleObservers: [NSObjectProtocol] = []
        private var lastMouseForward: CFTimeInterval = 0
        private var lastPointerX: CGFloat = -1
        private var lastPointerY: CGFloat = -1

        init(onStatus: @escaping (String, String) -> Void) {
            self.onStatus = onStatus
        }

        func attach(webView: WKWebView) {
            self.webView = webView

            mouseMonitor = NSEvent.addLocalMonitorForEvents(matching: [.mouseMoved]) { [weak self] event in
                self?.forwardMouseEvent(event)
                return event
            }

            let nc = NotificationCenter.default
            let names: [Notification.Name] = [
                NSWindow.didChangeOcclusionStateNotification,
                NSWindow.didMiniaturizeNotification,
                NSWindow.didDeminiaturizeNotification,
                NSApplication.didHideNotification,
                NSApplication.didUnhideNotification
            ]
            lifecycleObservers = names.map { name in
                nc.addObserver(forName: name, object: nil, queue: .main) { [weak self] _ in
                    Task { @MainActor [weak self] in
                        self?.syncWebGLPauseState()
                    }
                }
            }
        }

        @MainActor
        private func syncWebGLPauseState() {
            guard let win = webView?.window else { return }
            let visible = !NSApp.isHidden && win.occlusionState.contains(.visible) && !win.isMiniaturized
            webView?.evaluateJavaScript("window.RedmiBgEngine?.setPaused(\(visible ? "false" : "true"));", completionHandler: nil)
        }

        func teardown(webView: WKWebView) {
            if let mouseMonitor {
                NSEvent.removeMonitor(mouseMonitor)
                self.mouseMonitor = nil
            }
            let nc = NotificationCenter.default
            for obs in lifecycleObservers {
                nc.removeObserver(obs)
            }
            lifecycleObservers.removeAll()
            webView.configuration.userContentController.removeScriptMessageHandler(forName: "bgStatus")
            webView.evaluateJavaScript("window.stopWebGLBackground?.();", completionHandler: nil)
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            isLoaded = true
            pushFullConfigure(force: true)
        }

        func retriggerOnResize() {
            guard isLoaded else { return }
            webView?.evaluateJavaScript("window.dispatchEvent(new Event('resize'));", completionHandler: nil)
            if isEngineReady {
                pushFullConfigure(force: true)
            }
        }

        func apply(categoryId: String, blur: Double, dim: Double, speedSec: Double, cycleTrigger: Int) {
            let categoryChanged = (pendingCategory != categoryId)
            let cycleChanged = (lastCycleTrigger != cycleTrigger)
            let atmosphereChanged = (lastSentBlur != blur) || (lastSentDim != dim) || (lastSentSpeed != speedSec)

            pendingCategory = categoryId
            pendingBlur = blur
            pendingDim = dim
            pendingSpeed = speedSec
            lastCycleTrigger = cycleTrigger

            guard isLoaded, let webView else { return }

            if categoryChanged || !isEngineReady || lastPushedCategory != categoryId {
                pushFullConfigure(force: true)
            } else {
                if atmosphereChanged {
                    lastSentBlur = blur
                    lastSentDim = dim
                    lastSentSpeed = speedSec
                    let js = "window.RedmiBgEngine?.setAtmosphere({blur:\(blur),dim:\(dim),speedSec:\(speedSec)});"
                    webView.evaluateJavaScript(js, completionHandler: nil)
                }
                if cycleChanged {
                    webView.evaluateJavaScript("window.RedmiBgEngine?.cycleNow();", completionHandler: nil)
                }
            }
        }

        private func pushFullConfigure(force: Bool) {
            guard let webView else { return }
            lastPushedCategory = pendingCategory
            lastSentBlur = pendingBlur
            lastSentDim = pendingDim
            lastSentSpeed = pendingSpeed
            let escaped = pendingCategory
                .replacingOccurrences(of: "\\", with: "\\\\")
                .replacingOccurrences(of: "\"", with: "\\\"")
            let js = """
            window.RedmiBgEngine?.configure({
              category: "\(escaped)",
              blur: \(pendingBlur),
              dim: \(pendingDim),
              speedSec: \(pendingSpeed),
              force: \(force ? "true" : "false")
            });
            """
            webView.evaluateJavaScript(js, completionHandler: nil)
        }

        @MainActor
        private func forwardMouseEvent(_ event: NSEvent) {
            guard NSApp.isActive,
                  !NSApp.isHidden,
                  isLoaded,
                  isEngineReady,
                  let webView,
                  let win = webView.window,
                  win.isVisible,
                  !win.isMiniaturized,
                  win.occlusionState.contains(.visible),
                  event.window === win else { return }
            let now = CACurrentMediaTime()
            guard now - lastMouseForward >= (1.0 / 20.0) else { return }

            let loc = webView.convert(event.locationInWindow, from: nil)
            let bounds = webView.bounds
            guard bounds.width > 1, bounds.height > 1 else { return }
            let nx = max(0.0, min(1.0, loc.x / bounds.width))
            let ny = max(0.0, min(1.0, 1.0 - (loc.y / bounds.height)))
            guard abs(nx - lastPointerX) >= 0.002 || abs(ny - lastPointerY) >= 0.002 else { return }
            lastMouseForward = now
            lastPointerX = nx
            lastPointerY = ny
            webView.evaluateJavaScript(String(format: "window.RedmiBgEngine?.dispatchPointer(%.4f, %.4f);", nx, ny), completionHandler: nil)
        }

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "bgStatus",
                  let dict = message.body as? [String: Any] else { return }
            if (dict["ready"] as? Bool) == true {
                isLoaded = true
                isEngineReady = true
                if lastPushedCategory != pendingCategory {
                    pushFullConfigure(force: true)
                }
                return
            }
            let resolved = (dict["resolved"] as? String) ?? ""
            let shader = (dict["shader"] as? String) ?? ""
            DispatchQueue.main.async {
                self.onStatus(resolved, shader)
            }
        }
    }
}
