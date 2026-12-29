# Graph Report - RedmiBudsMac  (2026-12-28)

## Corpus Check
- 17 files · ~641,896 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2603 nodes · 6127 edges · 114 communities (72 shown, 40 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 370 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c813199d`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- BudsManager
- EqPreset
- View
- ContentView
- Coordinator
- .subVectors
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
- constructor
- yt
- .constructor
- Kn
- eh
- ds
- .add
- BinauralPalette
- .fromArray
- ke
- Ne
- ls
- .normalize
- sn
- .toJSON
- ml
- ct
- _
- ec
- re
- GestureType
- us
- webgl-backgrounds.js
- bl
- .sendReadConfig
- .dot
- .applyMatrix4
- pt
- zt
- RedmiBudsAppDelegate
- .update
- gt
- se
- ei
- Wn
- mc
- ._update
- .x
- vt
- tn
- ps
- nl
- .fromJSON
- UInt8
- GestureAction
- gr
- Ce
- KeyboardNavController
- Na
- .dispatchEvent
- KeyboardNavigation.swift
- At
- .getRenderList
- U
- fl
- xs
- .intersectsTriangle
- q
- ws
- .removeEventListener
- wo
- St
- yi
- sr
- .invert
- Zc
- qo
- Xe
- W
- .parse
- ti
- K
- ge
- rh
- mo
- ta
- Lc
- el
- e
- Yl
- xc
- copy
- rc
- jn
- tn
- ks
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
- `.body` --calls--> `NavContext`  [INFERRED]
  Sources/RedmiBudsMac/ContentView.swift → Sources/RedmiBudsMac/KeyboardNavigation.swift
- `.body` --calls--> `ShaderBackgroundView`  [INFERRED]
  Sources/RedmiBudsMac/ContentView.swift → Sources/RedmiBudsMac/ShaderBackground.swift
- `xi()` --indirect_call--> `f()`  [INFERRED]
  Sources/RedmiBudsMac/Resources/BinauralBg/js/ogl.js → Sources/RedmiBudsMac/Resources/BinauralBg/js/vendor/three.min.js

## Import Cycles
- None detected.

## Communities (114 total, 40 thin omitted)

### Community 0 - "BudsManager"
Cohesion: 0.19
Nodes (10): IOBluetoothDevice, IOBluetoothRFCOMMChannel, IOBluetoothRFCOMMChannelDelegate, IOReturn, ObservableObject, BudsManager, .protectHdAudio, Int (+2 more)

### Community 1 - "EqPreset"
Cohesion: 0.11
Nodes (15): Combine, CoreAudio, Foundation, IOBluetooth, EqPreset, balanced, enhanceBass, enhanceTreble (+7 more)

### Community 2 - "View"
Cohesion: 0.11
Nodes (33): ClosedRange, .body, AtmosphereItemCard, .body, AtmosphereSectionView, .body, AtmosphereSliderRow, .body (+25 more)

### Community 3 - "ContentView"
Cohesion: 0.14
Nodes (20): FocusState, Hashable, Identifiable, AtmosphereGridView, .filteredItems, ContentView, .activeBackgroundItem, .body (+12 more)

### Community 4 - "Coordinator"
Cohesion: 0.07
Nodes (31): CFTimeInterval, Context, DispatchWorkItem, NSObject, NSPoint, NSSize, NSView, NSViewRepresentable (+23 more)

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
Cohesion: 0.04
Nodes (43): 1.1 Descoberta e Conexão RFCOMM (`BudsManager.swift`), 1.2 Estrutura do Frame RCSP (`RCSPProtocol.swift`), 1. Comunicação Bluetooth & Protocolo RCSP, 2. Proteção Áudio HD (`AudioGuard.swift`), 3.1 Resolução Segura sem Servidor HTTP (`BinauralSchemeHandler`), 3.2 `ResizableWebView` (Pass-through) e Ponte Swift ↔ JS, 3.3 Catálogo Completo (46 Entradas), 3. Motor de Shaders & Backgrounds (`ShaderBackground.swift` + `BinauralBg/`) (+35 more)

### Community 12 - "ya"
Cohesion: 0.08
Nodes (21): Ah, ao(), co(), eo(), fh, hh, ho(), io() (+13 more)

### Community 13 - "ar"
Cohesion: 0.16
Nodes (4): ar, dr(), pr(), rr()

### Community 14 - "three.min.js"
Cohesion: 0.03
Nodes (36): Vr(), bi(), bs, $c(), fi(), Ga, Hi(), hr() (+28 more)

### Community 15 - ".copy"
Cohesion: 0.15
Nodes (5): he(), Lt, Ot, ur(), ye()

### Community 16 - "constructor"
Cohesion: 0.09
Nodes (12): ca, constructor(), Da, v(), en, fa, mn, i() (+4 more)

### Community 17 - "yt"
Cohesion: 0.08
Nodes (3): vi(), h(), yt

### Community 18 - ".constructor"
Cohesion: 0.11
Nodes (28): br(), ci, d(), u(), y(), er(), gi(), v() (+20 more)

### Community 19 - "Kn"
Cohesion: 0.11
Nodes (4): fs, Jl, Kn, vl()

### Community 21 - "ds"
Cohesion: 0.21
Nodes (13): ds(), G(), k(), V(), z(), s(), A(), F() (+5 more)

### Community 22 - ".add"
Cohesion: 0.15
Nodes (8): t(), l(), o(), i(), a(), parseObject(), l(), o()

### Community 23 - "BinauralPalette"
Cohesion: 0.25
Nodes (9): Content, .body, .body, BinauralPalette, KeyboardFocusRingModifier, LiquidGlassCardModifier, Bool, CGFloat (+1 more)

### Community 24 - ".fromArray"
Cohesion: 0.08
Nodes (3): dl, ia, la

### Community 25 - "ke"
Cohesion: 0.10
Nodes (7): cr, er, Jt, ke, ki(), mt, we()

### Community 28 - ".normalize"
Cohesion: 0.11
Nodes (5): S(), setDirection(), setFromCamera(), M(), b()

### Community 29 - "sn"
Cohesion: 0.06
Nodes (7): an, ln, on, pn, sn, un, Yh()

### Community 30 - ".toJSON"
Cohesion: 0.10
Nodes (4): ac, Al, r(), tc

### Community 32 - "ct"
Cohesion: 0.14
Nodes (4): ct(), es(), ns(), Mt()

### Community 33 - "_"
Cohesion: 0.04
Nodes (37): _, ae(), at, bs(), bt(), ce(), ct(), dt (+29 more)

### Community 36 - "GestureType"
Cohesion: 0.12
Nodes (17): CaseIterable, BudsTab, atmosphere, gestures, .icon, .id, overview, settings (+9 more)

### Community 37 - "us"
Cohesion: 0.11
Nodes (7): clone(), hs, kl, Ql, us(), w(), Xn()

### Community 38 - "webgl-backgrounds.js"
Cohesion: 0.07
Nodes (65): activeRafHandles, buildStrandsPalette(), cancelAnimationFrame(), easePower2InOut(), flushPendingResumeCallbacks(), getOptimizedDPR(), hexToRgb(), hexToRgbArr() (+57 more)

### Community 40 - ".sendReadConfig"
Cohesion: 0.20
Nodes (8): App, Scene, Bool, Data, UInt16, UInt8, RedmiBudsMacApp, .body

### Community 45 - "zt"
Cohesion: 0.14
Nodes (9): be(), Ie(), Ne(), nn(), rn, l(), h(), l() (+1 more)

### Community 46 - "RedmiBudsAppDelegate"
Cohesion: 0.20
Nodes (8): Notification, NSApplication, NSApplicationDelegate, NSWindow, RedmiBudsAppDelegate, Bool, NSObjectProtocol, Void

### Community 47 - ".update"
Cohesion: 0.14
Nodes (6): cs, is, rr, wt, xt, Ys()

### Community 48 - "gt"
Cohesion: 0.19
Nodes (12): v(), H, j(), L(), tt(), tr, R(), B() (+4 more)

### Community 49 - "se"
Cohesion: 0.06
Nodes (4): as(), is(), os(), se

### Community 50 - "ei"
Cohesion: 0.17
Nodes (3): ei, hl, ul

### Community 51 - "Wn"
Cohesion: 0.11
Nodes (22): _allocateTargets(), _applyPMREM(), _blur(), _cleanup(), compileCubemapShader(), compileEquirectangularShader(), _compileMaterial(), fromCubemap() (+14 more)

### Community 52 - "mc"
Cohesion: 0.23
Nodes (3): dc, mc(), pc

### Community 56 - "tn"
Cohesion: 0.05
Nodes (8): bo, dt(), $e(), ms(), Qe(), ss(), tn, ut()

### Community 57 - "ps"
Cohesion: 0.23
Nodes (10): O(), U(), ps(), I(), J(), K(), N(), Q() (+2 more)

### Community 59 - ".fromJSON"
Cohesion: 0.10
Nodes (4): n(), parseShapes(), pl, zl

### Community 60 - "UInt8"
Cohesion: 0.21
Nodes (9): BatteryLevel, RcspPacket, RCSPProtocol, RcspStreamParser, Bool, Data, Int, UInt16 (+1 more)

### Community 61 - "GestureAction"
Cohesion: 0.18
Nodes (11): GestureAction, gameMode, .id, nextTrack, playPause, previousTrack, .title, unassigned (+3 more)

### Community 63 - "Ce"
Cohesion: 0.06
Nodes (6): Ee(), Se(), Te(), Ce, sh, Wl

### Community 65 - "KeyboardNavController"
Cohesion: 0.17
Nodes (17): Equatable, KeyboardNavController, NavContext, NavDirection, down, left, right, up (+9 more)

### Community 66 - "Na"
Cohesion: 0.18
Nodes (5): Ba, Ko, Na, _o, to()

### Community 67 - ".dispatchEvent"
Cohesion: 0.11
Nodes (6): Re(), vs(), gs, ts(), v(), ys

### Community 68 - "KeyboardNavigation.swift"
Cohesion: 0.27
Nodes (6): AppKit, CGRect, PreferenceKey, NavFramesPreferenceKey, SwiftUI, WebKit

### Community 69 - "At"
Cohesion: 0.06
Nodes (5): me(), pe, xe(), At, fe

### Community 71 - "U"
Cohesion: 0.05
Nodes (17): ai(), ci(), di(), _e(), fi(), gi(), hi(), ii() (+9 more)

### Community 74 - ".intersectsTriangle"
Cohesion: 0.10
Nodes (7): ft, gt, ht, kt(), mr, Ut(), yr

### Community 75 - "q"
Cohesion: 0.23
Nodes (3): p(), q, zi()

### Community 76 - "ws"
Cohesion: 0.18
Nodes (12): C(), f(), mt(), _t, ws(), At(), Ct(), Dt() (+4 more)

### Community 77 - ".removeEventListener"
Cohesion: 0.33
Nodes (6): dispose(), s(), a(), G(), U(), i()

### Community 78 - "wo"
Cohesion: 0.18
Nodes (3): jo, wo, xo

### Community 80 - "yi"
Cohesion: 0.25
Nodes (5): Et, ni, Tt(), yi(), Zh()

### Community 81 - "sr"
Cohesion: 0.18
Nodes (7): J, _r, sr(), C(), et(), N(), xs()

### Community 82 - ".invert"
Cohesion: 0.09
Nodes (5): qn, _s(), n(), updateMatrixWorld(), b()

### Community 85 - "Xe"
Cohesion: 0.08
Nodes (9): _a, cs, Do, fo(), go, Rs, Vs, Xe() (+1 more)

### Community 86 - "W"
Cohesion: 0.06
Nodes (14): bi(), Fs(), _i(), on, pn, pt, Si(), Ti() (+6 more)

### Community 88 - "ti"
Cohesion: 0.17
Nodes (7): bind(), bindSkeletons(), getValue(), parseSkeletons(), setValue(), Si(), ti

### Community 89 - "K"
Cohesion: 0.22
Nodes (3): br, K, kr

### Community 92 - "mo"
Cohesion: 0.38
Nodes (3): mo(), l(), po

### Community 94 - "Lc"
Cohesion: 0.08
Nodes (4): bc, getInput(), getOutput(), Lc

### Community 96 - "e"
Cohesion: 0.10
Nodes (16): cl, i(), ii, il(), load(), oc, ol, parse() (+8 more)

### Community 102 - "copy"
Cohesion: 0.06
Nodes (9): Aa, ai, bt, copy(), li(), Ra, Rl, sc (+1 more)

### Community 106 - "jn"
Cohesion: 0.18
Nodes (5): cn, dn, fn, hn, jn()

### Community 109 - "tn"
Cohesion: 0.15
Nodes (6): fr(), A(), E(), m(), ns(), tn

### Community 123 - "V"
Cohesion: 0.08
Nodes (4): De(), ji(), qi(), V

### Community 130 - "it"
Cohesion: 0.10
Nodes (7): Ds(), it, or, Os(), Rt(), St, ui()

### Community 136 - ".z"
Cohesion: 0.09
Nodes (3): Gs(), Hs(), Xs()

## Knowledge Gaps
- **105 isolated node(s):** `PackageDescription`, `CoreAudio`, `IOBluetooth`, `Combine`, `overview` (+100 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 754 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **40 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `_` connect `_` to `it`, `.subVectors`, `.z`, `ar`, `three.min.js`, `.copy`, `ke`, `le`, `en`, `re`, `webgl-backgrounds.js`, `.applyMatrix4`, `pt`, `zt`, `.update`, `gt`, `.x`, `gr`, `Ce`, `.dispatchEvent`, `At`, `.getRenderList`, `U`, `xs`, `.intersectsTriangle`, `q`, `sr`, `W`, `K`, `tn`, `ks`, `V`?**
  _High betweenness centrality (0.198) - this node is a cross-community bridge._
- **Why does `ws()` connect `ws` to `Lt`, `three.min.js`, `constructor`, `.constructor`, `ds`, `.add`, `.fromArray`, `yo`, `ct`, `.applyMatrix4`, `gt`, `se`, `ei`, `._update`, `vt`, `tn`, `ps`, `Ce`, `.multiplyScalar`, `.dispatchEvent`, `xs`, `q`, `.removeEventListener`, `St`, `yi`, `sr`, `.invert`, `Xe`, `W`, `ti`, `K`, `copy`?**
  _High betweenness centrality (0.150) - this node is a cross-community bridge._
- **Why does `Lt` connect `Lt` to `.subVectors`, `three.min.js`, `constructor`, `yt`, `.constructor`, `eh`, `ds`, `.add`, `Ne`, `ls`, `.normalize`, `sn`, `ml`, `ec`, `re`, `us`, `.dot`, `.applyMatrix4`, `.getX`, `pt`, `se`, `.fromJSON`, `Ce`, `.multiplyScalar`, `.dispatchEvent`, `At`, `ws`, `.invert`, `.parse`, `ti`, `rh`, `Yl`, `copy`, `jn`, `jt`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `ws()` (e.g. with `L()` and `R()`) actually correct?**
  _`ws()` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `CoreAudio`, `IOBluetooth` to the rest of the system?**
  _105 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `EqPreset` be split into smaller, more focused modules?**
  _Cohesion score 0.1111111111111111 - nodes in this community are weakly interconnected._
- **Should `View` be split into smaller, more focused modules?**
  _Cohesion score 0.11428571428571428 - nodes in this community are weakly interconnected._