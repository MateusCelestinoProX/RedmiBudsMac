# Graph Report - RedmiBudsMac  (2026-12-08)

## Corpus Check
- 16 files · ~635,907 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2538 nodes · 5844 edges · 123 communities (77 shown, 42 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 352 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `367698c3`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- BudsManager
- GestureAction
- View
- EqPreset
- Coordinator
- .normalize
- Lt
- .lockBuiltInMicrophone
- package_app.sh
- compile_and_run.sh
- Package.swift
- Redmi Buds 6 Play — macOS Pro Control (`RedmiBudsMac`)
- ya
- ar
- three.min.js
- LiquidGlassCardModifier
- en
- yt
- e
- us
- rt
- ds
- copy
- .lookAt
- .fromArray
- .copy
- .applyMatrix4
- String
- Ne
- sn
- .toJSON
- ml
- ct
- _
- ec
- re
- .sendReadConfig
- constructor
- webgl-backgrounds.js
- bl
- clone
- ol
- .constructor
- ls
- pt
- el
- RedmiBudsAppDelegate
- .update
- .rotateOnAxis
- se
- s
- Wn
- fo
- wo
- .x
- vt
- tn
- .fromJSON
- nl
- .lookAt
- UInt8
- bt
- gr
- Ce
- Kn
- qc
- Na
- eh
- RCSPProtocol.swift
- At
- .getRenderList
- U
- gt
- as
- .multiplyScalar
- q
- ws
- .dot
- parse
- St
- .intersectsTriangle
- sr
- updateMatrixWorld
- Zc
- qo
- ._update
- pt
- o
- bind
- K
- ge
- .translateOnAxis
- parseObject
- Lc
- load
- W
- .updateMatrix
- .updateWorldMatrix
- xc
- Tt
- Re
- ss
- Xe
- ts
- RedmiBudsMacApp
- tn
- ks
- .hitTest
- jt
- jc
- jn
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

## Communities (123 total, 42 thin omitted)

### Community 0 - "BudsManager"
Cohesion: 0.18
Nodes (10): IOBluetoothDevice, IOBluetoothRFCOMMChannel, IOBluetoothRFCOMMChannelDelegate, IOReturn, ObservableObject, BudsManager, .protectHdAudio, Int (+2 more)

### Community 1 - "GestureAction"
Cohesion: 0.18
Nodes (11): GestureAction, gameMode, .id, nextTrack, playPause, previousTrack, .title, unassigned (+3 more)

### Community 2 - "View"
Cohesion: 0.13
Nodes (29): ClosedRange, .body, AtmosphereItemCard, .body, AtmosphereSectionView, .body, AtmosphereSliderRow, .body (+21 more)

### Community 3 - "EqPreset"
Cohesion: 0.08
Nodes (27): CaseIterable, Identifiable, BudsTab, atmosphere, .icon, .id, overview, settings (+19 more)

### Community 4 - "Coordinator"
Cohesion: 0.09
Nodes (22): Any, CFTimeInterval, Context, DispatchWorkItem, NSEvent, NSSize, NSViewRepresentable, Coordinator (+14 more)

### Community 5 - ".normalize"
Cohesion: 0.11
Nodes (5): ji(), kt(), mr, Ut(), yr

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
Cohesion: 0.07
Nodes (20): Ah, ao(), co(), eo(), fh, go, ho(), io() (+12 more)

### Community 13 - "ar"
Cohesion: 0.16
Nodes (4): ar, dr(), pr(), rr()

### Community 14 - "three.min.js"
Cohesion: 0.04
Nodes (28): Vr(), $c(), Hi(), hr(), intersectObject(), intersectObjects(), ir(), ji() (+20 more)

### Community 15 - "LiquidGlassCardModifier"
Cohesion: 0.13
Nodes (13): AppKit, Content, .body, .body, .body, SidebarView, .body, BinauralPalette (+5 more)

### Community 16 - "en"
Cohesion: 0.08
Nodes (12): ca, ci, v(), en, Ga, v(), g(), mn (+4 more)

### Community 17 - "yt"
Cohesion: 0.09
Nodes (3): vi(), h(), yt

### Community 18 - "e"
Cohesion: 0.15
Nodes (10): ze, br(), i(), er(), je, r(), n(), e() (+2 more)

### Community 19 - "us"
Cohesion: 0.23
Nodes (3): kl, Ql, us()

### Community 20 - "rt"
Cohesion: 0.12
Nodes (6): dispose(), ei, ni, rt, Tt, yi()

### Community 21 - "ds"
Cohesion: 0.15
Nodes (26): ds(), G(), k(), V(), s(), F(), G(), H() (+18 more)

### Community 22 - "copy"
Cohesion: 0.11
Nodes (3): Aa, copy(), sc

### Community 23 - ".lookAt"
Cohesion: 0.11
Nodes (11): be(), _e(), gt, rn, l(), Se(), we(), yi() (+3 more)

### Community 25 - ".copy"
Cohesion: 0.09
Nodes (7): er, he(), ke, Lt, Ot, ur(), ye()

### Community 26 - ".applyMatrix4"
Cohesion: 0.12
Nodes (4): ri(), an, Ea(), hh

### Community 27 - "String"
Cohesion: 0.16
Nodes (17): Hashable, AtmosphereGridView, .filteredItems, ContentView, .activeBackgroundItem, Int, BinauralBackgroundCatalog, BinauralBackgroundItem (+9 more)

### Community 28 - "Ne"
Cohesion: 0.09
Nodes (3): pe, ai, Ne

### Community 29 - "sn"
Cohesion: 0.05
Nodes (7): ac, ln, on, pn, sn, un, Yh()

### Community 32 - "ct"
Cohesion: 0.15
Nodes (3): ct(), es(), ns()

### Community 33 - "_"
Cohesion: 0.04
Nodes (40): _, ae(), at, bs(), bt(), ce(), ct(), dt (+32 more)

### Community 35 - "re"
Cohesion: 0.11
Nodes (3): qt, re, rh

### Community 36 - ".sendReadConfig"
Cohesion: 0.22
Nodes (8): Bool, Data, UInt16, UInt8, gestures, .body, .body, .body

### Community 37 - "constructor"
Cohesion: 0.17
Nodes (8): constructor(), pi(), p(), Si(), ti, update(), x(), wh()

### Community 38 - "webgl-backgrounds.js"
Cohesion: 0.06
Nodes (62): buildStrandsPalette(), easePower2InOut(), flushSuspendedCallbacks(), getOptimizedDPR(), hexToRgb(), hexToRgbArr(), initAcidSquares(), initAntigravity() (+54 more)

### Community 40 - "clone"
Cohesion: 0.15
Nodes (4): qs(), clone(), b(), xs

### Community 41 - "ol"
Cohesion: 0.08
Nodes (10): dl, gl, hl, ol, parseImages(), setTexturePath(), sl, uc (+2 more)

### Community 42 - ".constructor"
Cohesion: 0.13
Nodes (8): gs, mi(), m(), y(), v(), x(), y(), ys

### Community 46 - "RedmiBudsAppDelegate"
Cohesion: 0.13
Nodes (14): Notification, NSApplication, NSApplicationDelegate, NSObject, NSWindow, ObjectIdentifier, RedmiBudsAppDelegate, Bool (+6 more)

### Community 47 - ".update"
Cohesion: 0.10
Nodes (7): cs, Fs(), is, rr, wt, xt, Ys()

### Community 49 - "se"
Cohesion: 0.07
Nodes (3): Da, ia, se

### Community 50 - "s"
Cohesion: 0.18
Nodes (15): d(), u(), dc, y(), gi(), ka(), c(), mc() (+7 more)

### Community 51 - "Wn"
Cohesion: 0.11
Nodes (22): _allocateTargets(), _applyPMREM(), _blur(), _cleanup(), compileCubemapShader(), compileEquirectangularShader(), _compileMaterial(), fromCubemap() (+14 more)

### Community 52 - "fo"
Cohesion: 0.24
Nodes (4): fo(), mo(), l(), po

### Community 53 - "wo"
Cohesion: 0.18
Nodes (3): jo, wo, xo

### Community 56 - "tn"
Cohesion: 0.06
Nodes (8): bo, dt(), $e(), is(), ms(), Qe(), tn, ut()

### Community 57 - ".fromJSON"
Cohesion: 0.12
Nodes (4): n(), parseShapes(), pl, zl

### Community 58 - "nl"
Cohesion: 0.10
Nodes (3): il(), Ll, nl

### Community 60 - "UInt8"
Cohesion: 0.34
Nodes (6): RcspPacket, RCSPProtocol, Bool, Data, UInt16, UInt8

### Community 61 - "bt"
Cohesion: 0.14
Nodes (6): bt, ii, li(), parseTextures(), Ra, Mt()

### Community 64 - "Kn"
Cohesion: 0.14
Nodes (3): fs, Jl, Kn

### Community 66 - "Na"
Cohesion: 0.18
Nodes (5): Ba, Ko, Na, _o, to()

### Community 68 - "RCSPProtocol.swift"
Cohesion: 0.16
Nodes (7): Combine, CoreAudio, Foundation, IOBluetooth, BatteryLevel, RcspStreamParser, Int

### Community 69 - "At"
Cohesion: 0.06
Nodes (3): me(), At, fe

### Community 71 - "U"
Cohesion: 0.05
Nodes (15): ai(), ci(), di(), fi(), gi(), hi(), ii(), li() (+7 more)

### Community 72 - "gt"
Cohesion: 0.17
Nodes (11): v(), H, j(), L(), tt(), tr, R(), bi() (+3 more)

### Community 74 - ".multiplyScalar"
Cohesion: 0.15
Nodes (3): A(), setDirection(), setFromCamera()

### Community 75 - "q"
Cohesion: 0.36
Nodes (6): fr(), A(), E(), m(), p(), q

### Community 76 - "ws"
Cohesion: 0.17
Nodes (13): bs, C(), f(), mt(), _t, ws(), At(), Ct() (+5 more)

### Community 77 - ".dot"
Cohesion: 0.22
Nodes (4): S(), ht(), M(), b()

### Community 78 - "parse"
Cohesion: 0.16
Nodes (9): bindSkeletons(), ic, oc, parse(), parseAnimations(), parseGeometries(), parseMaterials(), parseSkeletons() (+1 more)

### Community 81 - "sr"
Cohesion: 0.10
Nodes (12): Ie(), J, Ne(), nn(), or, _r, sr(), C() (+4 more)

### Community 82 - "updateMatrixWorld"
Cohesion: 0.22
Nodes (3): _s(), n(), updateMatrixWorld()

### Community 86 - "pt"
Cohesion: 0.08
Nodes (12): bi(), _i(), Jt, mt, pn, pt, Si(), Ti() (+4 more)

### Community 87 - "o"
Cohesion: 0.16
Nodes (11): r(), s(), t(), l(), o(), i(), a(), o() (+3 more)

### Community 88 - "bind"
Cohesion: 0.50
Nodes (3): bind(), getValue(), setValue()

### Community 89 - "K"
Cohesion: 0.17
Nodes (3): br, K, kr

### Community 90 - "ge"
Cohesion: 0.20
Nodes (3): F(), z(), ge

### Community 93 - "parseObject"
Cohesion: 0.10
Nodes (7): fa, $l, parseObject(), Rs, ta, tc, Vs

### Community 94 - "Lc"
Cohesion: 0.08
Nodes (4): bc, getInput(), getOutput(), Lc

### Community 96 - "load"
Cohesion: 0.25
Nodes (3): cl, load(), rc

### Community 97 - "W"
Cohesion: 0.29
Nodes (3): on, un, W

### Community 103 - "Tt"
Cohesion: 0.40
Nodes (3): Et, Tt(), Zh()

### Community 106 - "Xe"
Cohesion: 0.12
Nodes (7): _a, cs, Do, hs, w(), Xe(), zo

### Community 108 - "RedmiBudsMacApp"
Cohesion: 0.67
Nodes (3): App, Scene, RedmiBudsMacApp

### Community 116 - "jn"
Cohesion: 0.17
Nodes (6): cn, dn, fn, hn, jn(), Xn()

### Community 123 - "V"
Cohesion: 0.07
Nodes (5): cr, De(), ki(), qi(), V

### Community 130 - "it"
Cohesion: 0.13
Nodes (4): Ds(), it, St, ui()

### Community 136 - ".z"
Cohesion: 0.09
Nodes (3): Gs(), Hs(), Xs()

## Knowledge Gaps
- **97 isolated node(s):** `PackageDescription`, `CoreAudio`, `IOBluetooth`, `Combine`, `overview` (+92 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 740 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **42 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ws()` connect `ws` to `Lt`, `three.min.js`, `en`, `rt`, `ds`, `copy`, `yo`, `.applyMatrix4`, `Ne`, `.toJSON`, `constructor`, `clone`, `.constructor`, `se`, `s`, `vt`, `tn`, `bt`, `Ce`, `eh`, `At`, `gt`, `.multiplyScalar`, `q`, `parse`, `St`, `sr`, `updateMatrixWorld`, `._update`, `o`, `K`, `W`, `Tt`, `Xe`?**
  _High betweenness centrality (0.158) - this node is a cross-community bridge._
- **Why does `_` connect `_` to `it`, `.normalize`, `.z`, `ar`, `three.min.js`, `e`, `.lookAt`, `.copy`, `.applyMatrix4`, `Ne`, `le`, `en`, `re`, `webgl-backgrounds.js`, `clone`, `pt`, `.update`, `.rotateOnAxis`, `.x`, `gr`, `At`, `.getRenderList`, `U`, `gt`, `q`, `.intersectsTriangle`, `sr`, `pt`, `K`, `.translateOnAxis`, `W`, `Re`, `tn`, `ks`, `V`?**
  _High betweenness centrality (0.156) - this node is a cross-community bridge._
- **Why does `Lt` connect `Lt` to `three.min.js`, `en`, `e`, `ds`, `copy`, `.lookAt`, `.fromArray`, `.applyMatrix4`, `Ne`, `sn`, `ec`, `re`, `constructor`, `bl`, `clone`, `.constructor`, `ls`, `pt`, `s`, `tn`, `.lookAt`, `At`, `as`, `.multiplyScalar`, `ws`, `.dot`, `.intersectsTriangle`, `o`, `.translateOnAxis`, `.updateWorldMatrix`, `.constructor`, `.applyMatrix3`, `Xe`, `jt`, `jn`?**
  _High betweenness centrality (0.066) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `ws()` (e.g. with `L()` and `R()`) actually correct?**
  _`ws()` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `CoreAudio`, `IOBluetooth` to the rest of the system?**
  _97 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `View` be split into smaller, more focused modules?**
  _Cohesion score 0.12873563218390804 - nodes in this community are weakly interconnected._
- **Should `EqPreset` be split into smaller, more focused modules?**
  _Cohesion score 0.08262108262108261 - nodes in this community are weakly interconnected._