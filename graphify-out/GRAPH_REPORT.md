# Graph Report - RedmiBudsMac  (2026-12-28)

## Corpus Check
- 16 files · ~637,465 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2547 nodes · 5903 edges · 116 communities (67 shown, 45 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 351 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `065094db`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- BudsManager
- GestureAction
- View
- EqPreset
- Coordinator
- n
- Lt
- .lockBuiltInMicrophone
- package_app.sh
- compile_and_run.sh
- Package.swift
- Redmi Buds 6 Play — macOS Pro Control (`RedmiBudsMac`)
- ya
- ar
- three.min.js
- .copy
- en
- yt
- constructor
- kl
- eh
- ds
- copy
- LiquidGlassCardModifier
- .fromArray
- .intersectMeshes
- .applyMatrix4
- String
- Ne
- sn
- .toJSON
- ml
- ct
- _
- ec
- .multiplyScalar
- .sendReadConfig
- update
- webgl-backgrounds.js
- bl
- .updateProjectionMatrix
- ol
- ys
- ls
- pt
- zt
- RedmiBudsAppDelegate
- .update
- .translateOnAxis
- se
- hl
- _sceneToCubeUV
- fo
- ._update
- .x
- vt
- tn
- parse
- nl
- .fromJSON
- UInt8
- be
- gr
- Ce
- Kn
- BudsTab
- Na
- .dispatchEvent
- Jr
- At
- .getRenderList
- U
- fl
- q
- ws
- qc
- vl
- St
- Et
- sr
- .invert
- Zc
- qo
- Xe
- W
- BinauralSchemeHandler
- bind
- K
- .intersectsTriangle
- Al
- parseObject
- Lc
- el
- load
- pl
- rh
- xc
- Wl
- bt
- tn
- ks
- .hitTest
- jt
- jc
- V
- it
- .z
- yc
- yo
- le
- en
- nc

## God Nodes (most connected - your core abstractions)
1. `_` - 208 edges
2. `Lt` - 135 edges
3. `copy()` - 128 edges
4. `vt` - 91 edges
5. `ws()` - 74 edges
6. `tn` - 65 edges
7. `St` - 60 edges
8. `Ce` - 59 edges
9. `sn` - 53 edges
10. `se` - 49 edges

## Surprising Connections (you probably didn't know these)
- `BudsManager` --calls--> `RcspStreamParser`  [INFERRED]
  Sources/RedmiBudsMac/BudsManager.swift → Sources/RedmiBudsMac/RCSPProtocol.swift
- `.body` --calls--> `ContentView`  [INFERRED]
  Sources/RedmiBudsMac/RedmiBudsMacApp.swift → Sources/RedmiBudsMac/ContentView.swift
- `.body` --calls--> `ShaderBackgroundView`  [INFERRED]
  Sources/RedmiBudsMac/ContentView.swift → Sources/RedmiBudsMac/ShaderBackground.swift
- `xi()` --indirect_call--> `f()`  [INFERRED]
  Sources/RedmiBudsMac/Resources/BinauralBg/js/ogl.js → Sources/RedmiBudsMac/Resources/BinauralBg/js/vendor/three.min.js
- `ws()` --indirect_call--> `R()`  [INFERRED]
  Sources/RedmiBudsMac/Resources/BinauralBg/js/vendor/three.min.js → Sources/RedmiBudsMac/Resources/BinauralBg/js/ogl.js

## Import Cycles
- None detected.

## Communities (116 total, 45 thin omitted)

### Community 0 - "BudsManager"
Cohesion: 0.19
Nodes (10): IOBluetoothDevice, IOBluetoothRFCOMMChannel, IOBluetoothRFCOMMChannelDelegate, IOReturn, ObservableObject, BudsManager, .protectHdAudio, Int (+2 more)

### Community 1 - "GestureAction"
Cohesion: 0.08
Nodes (23): Combine, CoreAudio, Foundation, IOBluetooth, GestureAction, gameMode, .id, nextTrack (+15 more)

### Community 2 - "View"
Cohesion: 0.12
Nodes (30): ClosedRange, .body, AtmosphereItemCard, .body, AtmosphereSectionView, .body, AtmosphereSliderRow, .body (+22 more)

### Community 3 - "EqPreset"
Cohesion: 0.20
Nodes (10): EqPreset, balanced, enhanceBass, enhanceTreble, enhanceVoice, enhanceVolume, .icon, .id (+2 more)

### Community 4 - "Coordinator"
Cohesion: 0.09
Nodes (22): Any, CFTimeInterval, Context, DispatchWorkItem, NSEvent, NSSize, NSViewRepresentable, Coordinator (+14 more)

### Community 5 - "n"
Cohesion: 0.14
Nodes (7): ze, je, jn(), oi(), r(), n(), xi()

### Community 7 - ".lockBuiltInMicrophone"
Cohesion: 0.47
Nodes (4): AudioDeviceID, AudioGuard, Bool, String

### Community 8 - "package_app.sh"
Cohesion: 0.57
Nodes (6): build_product_path(), install_binary(), read_version_env(), package_app.sh script, sign_frameworks(), verify_binary_arches()

### Community 9 - "compile_and_run.sh"
Cohesion: 0.83
Nodes (3): fail(), log(), compile_and_run.sh script

### Community 11 - "Redmi Buds 6 Play — macOS Pro Control (`RedmiBudsMac`)"
Cohesion: 0.05
Nodes (40): 1.1 Descoberta e Conexão RFCOMM (`BudsManager.swift`), 1.2 Estrutura do Frame RCSP (`RCSPProtocol.swift`), 1. Comunicação Bluetooth & Protocolo RCSP, 2. Proteção Áudio HD (`AudioGuard.swift`), 3.1 Resolução Segura sem Servidor HTTP (`BinauralSchemeHandler`), 3.2 `ResizableWebView` (Pass-through) e Ponte Swift ↔ JS, 3.3 Catálogo Completo (46 Entradas), 3. Motor de Shaders & Backgrounds (`ShaderBackground.swift` + `BinauralBg/`) (+32 more)

### Community 12 - "ya"
Cohesion: 0.08
Nodes (21): Ah, ao(), co(), eo(), fh, hh, ho(), io() (+13 more)

### Community 13 - "ar"
Cohesion: 0.09
Nodes (6): ar, dr(), mr, pr(), yr, rr()

### Community 14 - "three.min.js"
Cohesion: 0.04
Nodes (34): bi(), bs, $c(), compileCubemapShader(), compileEquirectangularShader(), _compileMaterial(), $h(), Hi() (+26 more)

### Community 15 - ".copy"
Cohesion: 0.07
Nodes (12): er, he(), Jt, ke, Lt, mt, Ot, tr (+4 more)

### Community 16 - "en"
Cohesion: 0.09
Nodes (8): ca, Da, v(), en, Ga, mn, i(), yn()

### Community 18 - "constructor"
Cohesion: 0.11
Nodes (31): br(), constructor(), d(), u(), i(), y(), er(), gi() (+23 more)

### Community 19 - "kl"
Cohesion: 0.15
Nodes (3): kl, Ql, Yl

### Community 21 - "ds"
Cohesion: 0.11
Nodes (24): ds(), F(), G(), k(), V(), z(), ge, F() (+16 more)

### Community 23 - "LiquidGlassCardModifier"
Cohesion: 0.22
Nodes (9): Content, .body, .body, BinauralPalette, LiquidGlassCardModifier, Bool, CGFloat, SwiftUI (+1 more)

### Community 27 - "String"
Cohesion: 0.15
Nodes (18): Hashable, AtmosphereGridView, .filteredItems, ContentView, .activeBackgroundItem, .body, Int, BinauralBackgroundCatalog (+10 more)

### Community 28 - "Ne"
Cohesion: 0.10
Nodes (3): pe, ai, Ne

### Community 29 - "sn"
Cohesion: 0.05
Nodes (11): an, cn, dn, fn, hn, ln, on, pn (+3 more)

### Community 30 - ".toJSON"
Cohesion: 0.11
Nodes (4): ac, r(), tc, ts()

### Community 32 - "ct"
Cohesion: 0.14
Nodes (4): ct(), es(), ns(), Mt()

### Community 33 - "_"
Cohesion: 0.04
Nodes (40): _, ae(), at, bs(), bt(), ce(), ct(), dt (+32 more)

### Community 35 - ".multiplyScalar"
Cohesion: 0.08
Nodes (8): qt, S(), s(), A(), ht(), re, setDirection(), setFromCamera()

### Community 36 - ".sendReadConfig"
Cohesion: 0.22
Nodes (7): Bool, Data, UInt16, UInt8, gestures, .body, .body

### Community 37 - "update"
Cohesion: 0.07
Nodes (20): ci, clone(), ei, ni, pi(), p(), rt, Si() (+12 more)

### Community 38 - "webgl-backgrounds.js"
Cohesion: 0.07
Nodes (65): activeRafHandles, buildStrandsPalette(), cancelAnimationFrame(), easePower2InOut(), flushPendingResumeCallbacks(), getOptimizedDPR(), hexToRgb(), hexToRgbArr() (+57 more)

### Community 41 - "ol"
Cohesion: 0.11
Nodes (5): dl, ol, setTexturePath(), uc, vc

### Community 42 - "ys"
Cohesion: 0.24
Nodes (3): vs(), gs, ys

### Community 45 - "zt"
Cohesion: 0.21
Nodes (4): Ie(), Ne(), or, zt

### Community 46 - "RedmiBudsAppDelegate"
Cohesion: 0.14
Nodes (14): App, AppKit, Notification, NSApplication, NSApplicationDelegate, NSWindow, Scene, .body (+6 more)

### Community 47 - ".update"
Cohesion: 0.13
Nodes (6): cs, is, rr, wt, xt, Ys()

### Community 49 - "se"
Cohesion: 0.07
Nodes (4): as(), is(), os(), se

### Community 50 - "hl"
Cohesion: 0.16
Nodes (7): gl, hl, ii, parseImages(), parseTextures(), sl, ul

### Community 51 - "_sceneToCubeUV"
Cohesion: 0.16
Nodes (15): _allocateTargets(), _applyPMREM(), _blur(), _cleanup(), fromCubemap(), fromEquirectangular(), fromScene(), _fromTexture() (+7 more)

### Community 52 - "fo"
Cohesion: 0.24
Nodes (4): fo(), mo(), l(), po

### Community 53 - "._update"
Cohesion: 0.14
Nodes (3): jo, wo, xo

### Community 56 - "tn"
Cohesion: 0.05
Nodes (8): bo, dt(), $e(), ms(), Qe(), ss(), tn, ut()

### Community 57 - "parse"
Cohesion: 0.16
Nodes (9): bindSkeletons(), ic, oc, parse(), parseAnimations(), parseGeometries(), parseMaterials(), parseSkeletons() (+1 more)

### Community 58 - "nl"
Cohesion: 0.10
Nodes (3): il(), Ll, nl

### Community 59 - ".fromJSON"
Cohesion: 0.16
Nodes (3): n(), parseShapes(), zl

### Community 60 - "UInt8"
Cohesion: 0.21
Nodes (9): BatteryLevel, RcspPacket, RCSPProtocol, RcspStreamParser, Bool, Data, Int, UInt16 (+1 more)

### Community 61 - "be"
Cohesion: 0.19
Nodes (7): be(), gt, nn(), rn, l(), h(), l()

### Community 65 - "BudsTab"
Cohesion: 0.22
Nodes (9): CaseIterable, Identifiable, BudsTab, atmosphere, .icon, .id, overview, settings (+1 more)

### Community 66 - "Na"
Cohesion: 0.18
Nodes (5): Ba, Ko, Na, _o, to()

### Community 68 - "Jr"
Cohesion: 0.22
Nodes (7): Vr(), Jr(), kr(), nr(), qr(), vr(), zr()

### Community 69 - "At"
Cohesion: 0.06
Nodes (3): xe(), At, fe

### Community 71 - "U"
Cohesion: 0.05
Nodes (16): ai(), ci(), di(), fi(), gi(), hi(), ii(), li() (+8 more)

### Community 75 - "q"
Cohesion: 0.23
Nodes (3): p(), q, zi()

### Community 76 - "ws"
Cohesion: 0.07
Nodes (30): dispose(), s(), t(), fi(), gn(), C(), G(), H() (+22 more)

### Community 81 - "sr"
Cohesion: 0.14
Nodes (12): v(), H, J, _r, sr(), C(), et(), j() (+4 more)

### Community 82 - ".invert"
Cohesion: 0.11
Nodes (5): we(), qn, _s(), n(), updateMatrixWorld()

### Community 85 - "Xe"
Cohesion: 0.09
Nodes (8): _a, cs, Do, go, hs, Rs, Xe(), zo

### Community 86 - "W"
Cohesion: 0.06
Nodes (13): bi(), Fs(), _i(), on, pn, pt, Se(), Si() (+5 more)

### Community 87 - "BinauralSchemeHandler"
Cohesion: 0.25
Nodes (7): NSObject, ObjectIdentifier, BinauralSchemeHandler, Bool, Data, URL, WKURLSchemeHandler

### Community 89 - "K"
Cohesion: 0.22
Nodes (3): br, K, kr

### Community 90 - ".intersectsTriangle"
Cohesion: 0.25
Nodes (4): ft, ht, kt(), Ut()

### Community 93 - "parseObject"
Cohesion: 0.15
Nodes (6): fa, $l, parseObject(), ta, Vs, Wn

### Community 94 - "Lc"
Cohesion: 0.08
Nodes (4): bc, getInput(), getOutput(), Lc

### Community 96 - "load"
Cohesion: 0.26
Nodes (3): cl, load(), rc

### Community 102 - "bt"
Cohesion: 0.12
Nodes (3): Aa, bt, Tt

### Community 109 - "tn"
Cohesion: 0.15
Nodes (6): fr(), A(), E(), m(), ns(), tn

### Community 123 - "V"
Cohesion: 0.08
Nodes (4): De(), ji(), qi(), V

### Community 130 - "it"
Cohesion: 0.15
Nodes (3): Ds(), it, St

### Community 136 - ".z"
Cohesion: 0.08
Nodes (4): Gs(), Hs(), qs(), Xs()

## Knowledge Gaps
- **99 isolated node(s):** `PackageDescription`, `CoreAudio`, `IOBluetooth`, `Combine`, `overview` (+94 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 743 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **45 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `_` connect `_` to `it`, `n`, `.z`, `ar`, `.copy`, `.intersectMeshes`, `.applyMatrix4`, `Ne`, `le`, `en`, `.multiplyScalar`, `webgl-backgrounds.js`, `ys`, `pt`, `zt`, `.update`, `.translateOnAxis`, `.x`, `be`, `gr`, `.dispatchEvent`, `Jr`, `At`, `.getRenderList`, `U`, `q`, `sr`, `.invert`, `W`, `K`, `.intersectsTriangle`, `tn`, `ks`, `V`?**
  _High betweenness centrality (0.185) - this node is a cross-community bridge._
- **Why does `ws()` connect `ws` to `n`, `Lt`, `three.min.js`, `.copy`, `en`, `constructor`, `ds`, `copy`, `.fromArray`, `yo`, `.applyMatrix4`, `Ne`, `ct`, `.multiplyScalar`, `update`, `se`, `vt`, `tn`, `parse`, `.dispatchEvent`, `q`, `St`, `sr`, `.invert`, `Xe`, `W`, `K`, `xc`, `bt`?**
  _High betweenness centrality (0.161) - this node is a cross-community bridge._
- **Why does `Lt` connect `Lt` to `n`, `three.min.js`, `en`, `constructor`, `kl`, `eh`, `copy`, `.fromArray`, `.applyMatrix4`, `Ne`, `sn`, `ec`, `.multiplyScalar`, `update`, `ys`, `ls`, `pt`, `.translateOnAxis`, `se`, `nl`, `.fromJSON`, `At`, `U`, `.length`, `.addVectors`, `ws`, `.invert`, `Xe`, `W`, `bt`, `jt`?**
  _High betweenness centrality (0.082) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `ws()` (e.g. with `L()` and `R()`) actually correct?**
  _`ws()` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `CoreAudio`, `IOBluetooth` to the rest of the system?**
  _99 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `GestureAction` be split into smaller, more focused modules?**
  _Cohesion score 0.08 - nodes in this community are weakly interconnected._
- **Should `View` be split into smaller, more focused modules?**
  _Cohesion score 0.12473118279569892 - nodes in this community are weakly interconnected._