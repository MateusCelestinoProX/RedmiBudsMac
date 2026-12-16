# Graph Report - RedmiBudsMac  (2026-12-16)

## Corpus Check
- 16 files · ~635,936 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2539 nodes · 5846 edges · 118 communities (72 shown, 43 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 351 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `f075528e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- BudsManager
- GestureAction
- View
- EqPreset
- Coordinator
- mr
- Lt
- .lockBuiltInMicrophone
- package_app.sh
- compile_and_run.sh
- Package.swift
- Redmi Buds 6 Play — macOS Pro Control (`RedmiBudsMac`)
- Xe
- ar
- three.min.js
- .intersectMeshes
- constructor
- yt
- e
- us
- ya
- gt
- copy
- rh
- .fromArray
- .copy
- .applyMatrix4
- String
- .normalize
- sn
- .toJSON
- ml
- ct
- _
- ec
- .multiplyScalar
- .sendReadConfig
- pi
- webgl-backgrounds.js
- bl
- .getCamera
- ol
- .constructor
- pt
- zt
- RedmiBudsAppDelegate
- .update
- ls
- se
- mi
- _allocateTargets
- fo
- wo
- .x
- vt
- tn
- .fromJSON
- nl
- zl
- UInt8
- bt
- gr
- Ce
- Kn
- qc
- Na
- AtmosphereSectionView
- RCSPProtocol.swift
- At
- .getRenderList
- U
- fl
- BinauralSchemeHandler
- q
- ws
- .dot
- parse
- St
- Ll
- sr
- updateMatrixWorld
- Zc
- qo
- qh
- W
- Rl
- bind
- K
- ge
- ic
- ms
- parseObject
- Lc
- rc
- load
- cn
- un
- .lookAt
- xc
- Do
- RedmiBudsMacApp
- tn
- ks
- .hitTest
- jt
- jc
- .subVectors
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

## Communities (118 total, 43 thin omitted)

### Community 0 - "BudsManager"
Cohesion: 0.19
Nodes (10): IOBluetoothDevice, IOBluetoothRFCOMMChannel, IOBluetoothRFCOMMChannelDelegate, IOReturn, ObservableObject, BudsManager, .protectHdAudio, Int (+2 more)

### Community 1 - "GestureAction"
Cohesion: 0.18
Nodes (11): GestureAction, gameMode, .id, nextTrack, playPause, previousTrack, .title, unassigned (+3 more)

### Community 2 - "View"
Cohesion: 0.10
Nodes (32): Content, .body, AtmosphereItemCard, .body, BatteryCard, .body, .detailView, EqSectionView (+24 more)

### Community 3 - "EqPreset"
Cohesion: 0.08
Nodes (27): CaseIterable, Identifiable, BudsTab, atmosphere, .icon, .id, overview, settings (+19 more)

### Community 4 - "Coordinator"
Cohesion: 0.09
Nodes (22): Any, CFTimeInterval, Context, DispatchWorkItem, NSEvent, NSSize, NSViewRepresentable, Coordinator (+14 more)

### Community 5 - "mr"
Cohesion: 0.14
Nodes (4): kt(), mr, Ut(), yr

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
Cohesion: 0.07
Nodes (19): _a, ao(), cs, eo(), go, ho(), hs, io() (+11 more)

### Community 13 - "ar"
Cohesion: 0.16
Nodes (4): ar, dr(), pr(), rr()

### Community 14 - "three.min.js"
Cohesion: 0.04
Nodes (31): Vr(), bi(), bs, $c(), Ga, Hi(), hr(), intersectObject() (+23 more)

### Community 15 - ".intersectMeshes"
Cohesion: 0.15
Nodes (3): cr, Fs(), ki()

### Community 16 - "constructor"
Cohesion: 0.09
Nodes (11): ca, constructor(), Da, v(), en, fi(), mn, V() (+3 more)

### Community 18 - "e"
Cohesion: 0.11
Nodes (25): ze, br(), co(), i(), ei, s(), t(), er() (+17 more)

### Community 19 - "us"
Cohesion: 0.13
Nodes (4): ai, kl, Ql, us()

### Community 20 - "ya"
Cohesion: 0.15
Nodes (7): Ah, fh, hh, lo(), Mh, uo(), ya

### Community 21 - "gt"
Cohesion: 0.11
Nodes (31): ds(), F(), G(), k(), V(), gn(), s(), A() (+23 more)

### Community 22 - "copy"
Cohesion: 0.07
Nodes (6): Aa, clone(), copy(), sc, Tt, Vs

### Community 25 - ".copy"
Cohesion: 0.08
Nodes (10): er, Jt, ke, Lt, mt, Ot, ui(), ur() (+2 more)

### Community 26 - ".applyMatrix4"
Cohesion: 0.14
Nodes (3): ri(), Ea(), h()

### Community 27 - "String"
Cohesion: 0.15
Nodes (17): Hashable, AtmosphereGridView, .filteredItems, ContentView, .activeBackgroundItem, .body, BinauralBackgroundCatalog, BinauralBackgroundItem (+9 more)

### Community 28 - ".normalize"
Cohesion: 0.09
Nodes (3): Ne, setDirection(), setFromCamera()

### Community 29 - "sn"
Cohesion: 0.05
Nodes (9): an, dn, fn, hn, ln, on, pn, sn (+1 more)

### Community 30 - ".toJSON"
Cohesion: 0.13
Nodes (4): ac, r(), tc, ts()

### Community 32 - "ct"
Cohesion: 0.16
Nodes (3): ct(), es(), ns()

### Community 33 - "_"
Cohesion: 0.04
Nodes (41): _, ae(), at, bs(), bt(), ce(), ct(), dt (+33 more)

### Community 36 - ".sendReadConfig"
Cohesion: 0.23
Nodes (7): Bool, Data, UInt16, UInt8, gestures, .body, .body

### Community 37 - "pi"
Cohesion: 0.11
Nodes (12): ci, dispose(), ni, i(), pi(), p(), Si(), ti (+4 more)

### Community 38 - "webgl-backgrounds.js"
Cohesion: 0.06
Nodes (63): gt, buildStrandsPalette(), easePower2InOut(), flushSuspendedCallbacks(), getOptimizedDPR(), hexToRgb(), hexToRgbArr(), initAcidSquares() (+55 more)

### Community 40 - ".getCamera"
Cohesion: 0.21
Nodes (3): b(), w(), xs

### Community 41 - "ol"
Cohesion: 0.12
Nodes (8): hl, ol, parseImages(), setTexturePath(), sl, uc, ul, vc

### Community 42 - ".constructor"
Cohesion: 0.18
Nodes (8): S(), gs, oi(), M(), b(), v(), y(), ys

### Community 44 - "pt"
Cohesion: 0.05
Nodes (5): ft, ht, Nt, eh, pt()

### Community 45 - "zt"
Cohesion: 0.21
Nodes (4): Ie(), Ne(), or, zt

### Community 46 - "RedmiBudsAppDelegate"
Cohesion: 0.16
Nodes (9): AppKit, Notification, NSApplication, NSApplicationDelegate, NSWindow, RedmiBudsAppDelegate, Bool, NSObjectProtocol (+1 more)

### Community 47 - ".update"
Cohesion: 0.13
Nodes (6): cs, is, rr, wt, xt, Ys()

### Community 49 - "se"
Cohesion: 0.06
Nodes (5): as(), ia, is(), os(), se

### Community 50 - "mi"
Cohesion: 0.12
Nodes (17): d(), u(), dc, y(), gi(), v(), mc(), mi() (+9 more)

### Community 51 - "_allocateTargets"
Cohesion: 0.15
Nodes (15): _allocateTargets(), _applyPMREM(), _blur(), _cleanup(), Et, fromCubemap(), fromEquirectangular(), fromScene() (+7 more)

### Community 52 - "fo"
Cohesion: 0.24
Nodes (4): fo(), mo(), l(), po

### Community 53 - "wo"
Cohesion: 0.18
Nodes (3): jo, wo, xo

### Community 56 - "tn"
Cohesion: 0.05
Nodes (8): bo, dt(), $e(), Ke(), Qe(), ss(), tn, ut()

### Community 59 - "zl"
Cohesion: 0.20
Nodes (4): n(), parseShapes(), Yl, zl

### Community 60 - "UInt8"
Cohesion: 0.34
Nodes (6): RcspPacket, RCSPProtocol, Bool, Data, UInt16, UInt8

### Community 61 - "bt"
Cohesion: 0.15
Nodes (6): bt, ii, li(), parseTextures(), Ra, Mt()

### Community 63 - "Ce"
Cohesion: 0.09
Nodes (5): Ee(), Re(), Te(), Ce, sh

### Community 64 - "Kn"
Cohesion: 0.11
Nodes (4): fs, Jl, Kn, vl()

### Community 66 - "Na"
Cohesion: 0.18
Nodes (5): Ba, Ko, Na, _o, to()

### Community 67 - "AtmosphereSectionView"
Cohesion: 0.28
Nodes (9): ClosedRange, AtmosphereSectionView, .body, AtmosphereSliderRow, .body, AtmosphereSlidersCard, .body, Double (+1 more)

### Community 68 - "RCSPProtocol.swift"
Cohesion: 0.16
Nodes (7): Combine, CoreAudio, Foundation, IOBluetooth, BatteryLevel, RcspStreamParser, Int

### Community 69 - "At"
Cohesion: 0.05
Nodes (5): me(), pe, xe(), At, fe

### Community 70 - ".getRenderList"
Cohesion: 0.17
Nodes (3): ci(), nr, zr

### Community 71 - "U"
Cohesion: 0.06
Nodes (13): ai(), di(), gi(), hi(), ii(), li(), mi(), ni() (+5 more)

### Community 74 - "BinauralSchemeHandler"
Cohesion: 0.25
Nodes (7): NSObject, ObjectIdentifier, BinauralSchemeHandler, Bool, Data, URL, WKURLSchemeHandler

### Community 76 - "ws"
Cohesion: 0.15
Nodes (13): C(), f(), setValue(), uh(), ws(), At(), Ct(), Dt() (+5 more)

### Community 77 - ".dot"
Cohesion: 0.18
Nodes (4): ht(), rt, setFromCartesianCoords(), setFromVector3()

### Community 78 - "parse"
Cohesion: 0.22
Nodes (7): bindSkeletons(), oc, parse(), parseAnimations(), parseGeometries(), parseSkeletons(), pc

### Community 81 - "sr"
Cohesion: 0.12
Nodes (14): v(), H, J, _r, sr(), C(), et(), j() (+6 more)

### Community 82 - "updateMatrixWorld"
Cohesion: 0.13
Nodes (4): _s(), n(), _sceneToCubeUV(), updateMatrixWorld()

### Community 85 - "qh"
Cohesion: 0.33
Nodes (7): compileCubemapShader(), compileEquirectangularShader(), _compileMaterial(), $h(), Kh(), qh(), tu()

### Community 86 - "W"
Cohesion: 0.05
Nodes (19): be(), bi(), _i(), nn(), on, pn, pt, rn (+11 more)

### Community 89 - "K"
Cohesion: 0.21
Nodes (3): br, K, kr

### Community 93 - "parseObject"
Cohesion: 0.13
Nodes (6): fa, $l, parseObject(), ta, Wl, Wn

### Community 94 - "Lc"
Cohesion: 0.08
Nodes (4): bc, getInput(), getOutput(), Lc

### Community 108 - "RedmiBudsMacApp"
Cohesion: 0.67
Nodes (3): App, Scene, RedmiBudsMacApp

### Community 109 - "tn"
Cohesion: 0.15
Nodes (6): fr(), A(), E(), m(), ns(), tn

### Community 116 - ".subVectors"
Cohesion: 0.10
Nodes (4): he(), ve, je, jn()

### Community 123 - "V"
Cohesion: 0.08
Nodes (4): De(), ji(), qi(), V

### Community 130 - "it"
Cohesion: 0.17
Nodes (3): Ds(), it, St

### Community 136 - ".z"
Cohesion: 0.08
Nodes (4): Gs(), Hs(), qs(), Xs()

## Knowledge Gaps
- **97 isolated node(s):** `PackageDescription`, `CoreAudio`, `IOBluetooth`, `Combine`, `overview` (+92 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 740 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **43 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `_` connect `_` to `it`, `mr`, `.z`, `ar`, `three.min.js`, `.intersectMeshes`, `e`, `.copy`, `.applyMatrix4`, `le`, `en`, `.multiplyScalar`, `webgl-backgrounds.js`, `pt`, `zt`, `.update`, `.x`, `gr`, `Ce`, `At`, `.getRenderList`, `U`, `q`, `sr`, `W`, `K`, `.lookAt`, `tn`, `ks`, `.subVectors`, `V`?**
  _High betweenness centrality (0.174) - this node is a cross-community bridge._
- **Why does `ws()` connect `ws` to `Lt`, `Xe`, `three.min.js`, `constructor`, `e`, `us`, `gt`, `copy`, `yo`, `.applyMatrix4`, `.multiplyScalar`, `pi`, `.getCamera`, `.constructor`, `se`, `mi`, `_allocateTargets`, `vt`, `tn`, `bt`, `q`, `parse`, `St`, `sr`, `updateMatrixWorld`, `W`, `K`?**
  _High betweenness centrality (0.166) - this node is a cross-community bridge._
- **Why does `Lt` connect `Lt` to `Xe`, `three.min.js`, `constructor`, `yt`, `e`, `gt`, `copy`, `.fromArray`, `.applyMatrix4`, `.normalize`, `sn`, `ec`, `.multiplyScalar`, `pi`, `.getCamera`, `.constructor`, `.getX`, `pt`, `se`, `mi`, `tn`, `nl`, `zl`, `Ce`, `At`, `.length`, `ws`, `.dot`, `W`, `.lookAt`, `.applyMatrix3`, `jt`, `.subVectors`?**
  _High betweenness centrality (0.062) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `ws()` (e.g. with `L()` and `R()`) actually correct?**
  _`ws()` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `CoreAudio`, `IOBluetooth` to the rest of the system?**
  _97 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `View` be split into smaller, more focused modules?**
  _Cohesion score 0.0990990990990991 - nodes in this community are weakly interconnected._
- **Should `EqPreset` be split into smaller, more focused modules?**
  _Cohesion score 0.08262108262108261 - nodes in this community are weakly interconnected._