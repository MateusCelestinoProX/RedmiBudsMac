# Graph Report - RedmiBudsMac  (2026-12-17)

## Corpus Check
- 16 files · ~636,405 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2543 nodes · 5888 edges · 113 communities (67 shown, 42 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 351 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `471c8e3d`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- BudsManager
- GestureAction
- View
- EqPreset
- Coordinator
- mc
- Lt
- .lockBuiltInMicrophone
- package_app.sh
- compile_and_run.sh
- Package.swift
- Redmi Buds 6 Play — macOS Pro Control (`RedmiBudsMac`)
- Xe
- ar
- three.min.js
- ke
- constructor
- yt
- i
- kl
- ya
- gt
- .constructor
- LiquidGlassCardModifier
- la
- .copy
- .handleIncomingData
- String
- Ne
- sn
- .toJSON
- ml
- bt
- _
- ec
- .subVectors
- .sendReadConfig
- update
- webgl-backgrounds.js
- bl
- .updateProjectionMatrix
- ol
- .constructor
- pt
- zt
- RedmiBudsAppDelegate
- .update
- ls
- se
- us
- Wn
- fo
- wo
- .x
- vt
- tn
- .fromArray
- nl
- zl
- UInt8
- GestureType
- gr
- Ce
- Kn
- ia
- Na
- ShaderBackground.swift
- At
- .getRenderList
- U
- fl
- .multiplyScalar
- .makeRotationFromQuaternion
- q
- ws
- ss
- vl
- St
- Et
- sr
- copy
- Zc
- qo
- zo
- W
- dn
- bind
- K
- ge
- ic
- parseObject
- Lc
- rc
- e
- cn
- xc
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

## Communities (113 total, 42 thin omitted)

### Community 0 - "BudsManager"
Cohesion: 0.23
Nodes (8): IOBluetoothDevice, IOBluetoothRFCOMMChannel, IOBluetoothRFCOMMChannelDelegate, IOReturn, ObservableObject, BudsManager, .protectHdAudio, Timer

### Community 1 - "GestureAction"
Cohesion: 0.18
Nodes (11): GestureAction, gameMode, .id, nextTrack, playPause, previousTrack, .title, unassigned (+3 more)

### Community 2 - "View"
Cohesion: 0.12
Nodes (31): ClosedRange, .body, AtmosphereItemCard, .body, AtmosphereSectionView, .body, AtmosphereSliderRow, .body (+23 more)

### Community 3 - "EqPreset"
Cohesion: 0.12
Nodes (14): Combine, CoreAudio, Foundation, IOBluetooth, EqPreset, balanced, enhanceBass, enhanceTreble (+6 more)

### Community 4 - "Coordinator"
Cohesion: 0.08
Nodes (29): Any, CFTimeInterval, Context, DispatchWorkItem, NSEvent, NSObject, NSSize, NSViewRepresentable (+21 more)

### Community 5 - "mc"
Cohesion: 0.22
Nodes (3): dc, mc(), uh()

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

### Community 12 - "Xe"
Cohesion: 0.08
Nodes (19): _a, ao(), co(), cs, Do, eo(), go, ho() (+11 more)

### Community 13 - "ar"
Cohesion: 0.07
Nodes (11): ar, dr(), ft, ht, kt(), mr, Ot, pr() (+3 more)

### Community 14 - "three.min.js"
Cohesion: 0.04
Nodes (34): Vr(), bi(), bs, $c(), er(), Ga, Hi(), hr() (+26 more)

### Community 15 - "ke"
Cohesion: 0.08
Nodes (8): cr, er, ke, ki(), tr, R(), ue(), we()

### Community 16 - "constructor"
Cohesion: 0.09
Nodes (9): ca, constructor(), Da, v(), en, v(), mn, i() (+1 more)

### Community 18 - "i"
Cohesion: 0.12
Nodes (25): ze, br(), i(), s(), t(), gi(), gn(), l() (+17 more)

### Community 19 - "kl"
Cohesion: 0.15
Nodes (3): kl, Ql, Yl

### Community 20 - "ya"
Cohesion: 0.15
Nodes (7): Ah, fh, hh, lo(), Mh, uo(), ya

### Community 21 - "gt"
Cohesion: 0.13
Nodes (28): ds(), F(), G(), k(), V(), s(), F(), G() (+20 more)

### Community 23 - "LiquidGlassCardModifier"
Cohesion: 0.24
Nodes (8): Content, .body, .body, BinauralPalette, LiquidGlassCardModifier, Bool, CGFloat, ViewModifier

### Community 25 - ".copy"
Cohesion: 0.18
Nodes (4): he(), Lt, ur(), ye()

### Community 26 - ".handleIncomingData"
Cohesion: 0.28
Nodes (5): Data, Int, UInt16, UInt8, UnsafeMutableRawPointer

### Community 27 - "String"
Cohesion: 0.11
Nodes (25): CaseIterable, Hashable, Identifiable, AtmosphereGridView, .filteredItems, BudsTab, atmosphere, .icon (+17 more)

### Community 28 - "Ne"
Cohesion: 0.09
Nodes (4): pe, ri(), ai, Ne

### Community 29 - "sn"
Cohesion: 0.05
Nodes (9): an, fn, hn, ln, on, pn, sn, un (+1 more)

### Community 30 - ".toJSON"
Cohesion: 0.11
Nodes (4): ac, Al, r(), ts()

### Community 31 - "ml"
Cohesion: 0.10
Nodes (3): dl, ml, Rl

### Community 32 - "bt"
Cohesion: 0.06
Nodes (9): Aa, bt, ct(), es(), li(), ns(), qc, Ra (+1 more)

### Community 33 - "_"
Cohesion: 0.04
Nodes (38): _, ae(), at, bs(), bt(), ct(), dt, Ei (+30 more)

### Community 35 - ".subVectors"
Cohesion: 0.06
Nodes (4): qt, ht(), re, rh

### Community 36 - ".sendReadConfig"
Cohesion: 0.23
Nodes (8): App, Scene, Bool, gestures, .body, .body, RedmiBudsMacApp, .body

### Community 37 - "update"
Cohesion: 0.13
Nodes (12): ci, fi(), pi(), p(), V(), Si(), ti, update() (+4 more)

### Community 38 - "webgl-backgrounds.js"
Cohesion: 0.07
Nodes (65): activeRafHandles, buildStrandsPalette(), cancelAnimationFrame(), easePower2InOut(), flushPendingResumeCallbacks(), getOptimizedDPR(), hexToRgb(), hexToRgbArr() (+57 more)

### Community 41 - "ol"
Cohesion: 0.10
Nodes (6): ol, pl, setTexturePath(), uc, ul, vc

### Community 42 - ".constructor"
Cohesion: 0.18
Nodes (5): gs, oi(), r(), v(), ys

### Community 44 - "pt"
Cohesion: 0.05
Nodes (3): Nt, eh, pt()

### Community 45 - "zt"
Cohesion: 0.21
Nodes (4): Ie(), Ne(), or, zt

### Community 46 - "RedmiBudsAppDelegate"
Cohesion: 0.19
Nodes (8): Notification, NSApplication, NSApplicationDelegate, NSWindow, .body, RedmiBudsAppDelegate, Bool, NSObjectProtocol

### Community 47 - ".update"
Cohesion: 0.12
Nodes (6): Fs(), is, rr, wt, xt, Ys()

### Community 50 - "us"
Cohesion: 0.11
Nodes (17): clone(), d(), u(), y(), A(), mi(), g(), m() (+9 more)

### Community 51 - "Wn"
Cohesion: 0.13
Nodes (21): _allocateTargets(), _applyPMREM(), _blur(), _cleanup(), compileCubemapShader(), compileEquirectangularShader(), _compileMaterial(), fromCubemap() (+13 more)

### Community 52 - "fo"
Cohesion: 0.24
Nodes (4): fo(), mo(), l(), po

### Community 53 - "wo"
Cohesion: 0.18
Nodes (3): jo, wo, xo

### Community 56 - "tn"
Cohesion: 0.05
Nodes (9): bo, dt(), $e(), is(), Ke(), ms(), Qe(), tn (+1 more)

### Community 57 - ".fromArray"
Cohesion: 0.10
Nodes (5): bindSkeletons(), el, oc, parseGeometries(), parseSkeletons()

### Community 59 - "zl"
Cohesion: 0.24
Nodes (3): n(), parseShapes(), zl

### Community 60 - "UInt8"
Cohesion: 0.21
Nodes (9): BatteryLevel, RcspPacket, RCSPProtocol, RcspStreamParser, Bool, Data, Int, UInt16 (+1 more)

### Community 61 - "GestureType"
Cohesion: 0.25
Nodes (8): GestureType, doubleTap, .id, longPress, singleTap, .title, tripleTap, String

### Community 63 - "Ce"
Cohesion: 0.06
Nodes (7): Ee(), Re(), Te(), xe(), Ce, sh, Wl

### Community 66 - "Na"
Cohesion: 0.18
Nodes (5): Ba, Ko, Na, _o, to()

### Community 67 - "ShaderBackground.swift"
Cohesion: 0.50
Nodes (3): AppKit, SwiftUI, WebKit

### Community 69 - "At"
Cohesion: 0.06
Nodes (3): me(), At, fe

### Community 71 - "U"
Cohesion: 0.05
Nodes (16): ai(), di(), fi(), gi(), hi(), ii(), li(), mi() (+8 more)

### Community 75 - "q"
Cohesion: 0.24
Nodes (3): p(), q, zi()

### Community 76 - "ws"
Cohesion: 0.09
Nodes (17): dispose(), ei, C(), f(), ni, rt, Tt, ws() (+9 more)

### Community 81 - "sr"
Cohesion: 0.15
Nodes (12): v(), H, J, _r, sr(), C(), et(), j() (+4 more)

### Community 82 - "copy"
Cohesion: 0.06
Nodes (15): _e(), copy(), Ea(), S(), hs, jn(), qn, _s() (+7 more)

### Community 86 - "W"
Cohesion: 0.05
Nodes (22): be(), bi(), gt, _i(), Jt, mt, nn(), on (+14 more)

### Community 88 - "bind"
Cohesion: 0.40
Nodes (3): bind(), getValue(), setValue()

### Community 89 - "K"
Cohesion: 0.21
Nodes (3): br, K, kr

### Community 93 - "parseObject"
Cohesion: 0.10
Nodes (7): fa, $l, parseObject(), Rs, ta, tc, Vs

### Community 94 - "Lc"
Cohesion: 0.08
Nodes (4): bc, getInput(), getOutput(), Lc

### Community 96 - "e"
Cohesion: 0.14
Nodes (14): cl, hl, ii, il(), load(), or(), parse(), parseAnimations() (+6 more)

### Community 109 - "tn"
Cohesion: 0.13
Nodes (7): cs, fr(), A(), E(), m(), ns(), tn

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
- **42 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `_` connect `_` to `it`, `.z`, `ar`, `three.min.js`, `ke`, `i`, `.copy`, `Ne`, `le`, `en`, `.subVectors`, `webgl-backgrounds.js`, `pt`, `zt`, `.update`, `.x`, `gr`, `Ce`, `At`, `.getRenderList`, `U`, `.makeRotationFromQuaternion`, `q`, `sr`, `copy`, `W`, `K`, `tn`, `ks`, `V`?**
  _High betweenness centrality (0.174) - this node is a cross-community bridge._
- **Why does `ws()` connect `ws` to `mc`, `Lt`, `Xe`, `three.min.js`, `ke`, `constructor`, `i`, `gt`, `yo`, `Ne`, `bt`, `update`, `.constructor`, `se`, `us`, `vt`, `tn`, `.fromArray`, `ia`, `.multiplyScalar`, `q`, `St`, `sr`, `copy`, `W`, `K`?**
  _High betweenness centrality (0.166) - this node is a cross-community bridge._
- **Why does `Lt` connect `Lt` to `three.min.js`, `constructor`, `yt`, `i`, `kl`, `gt`, `.constructor`, `Ne`, `sn`, `ec`, `.subVectors`, `.constructor`, `.getX`, `pt`, `ls`, `us`, `tn`, `.fromArray`, `Ce`, `At`, `.multiplyScalar`, `ws`, `copy`, `W`, `.applyMatrix3`, `jt`?**
  _High betweenness centrality (0.062) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `ws()` (e.g. with `L()` and `R()`) actually correct?**
  _`ws()` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `CoreAudio`, `IOBluetooth` to the rest of the system?**
  _99 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `View` be split into smaller, more focused modules?**
  _Cohesion score 0.11895161290322581 - nodes in this community are weakly interconnected._
- **Should `EqPreset` be split into smaller, more focused modules?**
  _Cohesion score 0.11764705882352941 - nodes in this community are weakly interconnected._