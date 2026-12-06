# Graph Report - RedmiBudsMac  (2026-12-06)

## Corpus Check
- 16 files · ~635,495 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 2522 nodes · 5810 edges · 113 communities (67 shown, 41 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 350 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `ee7701f4`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- BudsManager
- GestureAction
- View
- UInt8
- Coordinator
- .intersectMeshes
- Lt
- .lockBuiltInMicrophone
- package_app.sh
- compile_and_run.sh
- Package.swift
- Redmi Buds 6 Play — macOS Pro Control (`RedmiBudsMac`)
- no
- ar
- three.min.js
- LiquidGlassCardModifier
- en
- yt
- n
- us
- gt
- ps
- copy
- mc
- la
- .copy
- .invert
- String
- .multiplyScalar
- sn
- .toJSON
- ml
- ct
- _
- jn
- re
- .constructor
- eh
- webgl-backgrounds.js
- bl
- ds
- ol
- .dispatchEvent
- ls
- pt
- .fromJSON
- ke
- EqPreset
- se
- constructor
- Wn
- s
- wo
- .x
- vt
- tn
- pl
- nl
- Kn
- zl
- bt
- gr
- Ce
- rh
- qc
- Na
- parseObject
- Jr
- At
- .getRenderList
- U
- fl
- xs
- q
- ws
- bind
- ic
- St
- sr
- Tt
- Zc
- qo
- qh
- pt
- Tt
- .apply
- .getExtension
- ge
- .update
- .expandByObject
- Lc
- $c
- rc
- Yl
- xc
- tn
- ks
- .applyMatrix4
- jc
- V
- W
- .z
- yc
- .intersectsTriangle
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
- `RedmiBudsMacApp` --calls--> `BudsManager`  [INFERRED]
  Sources/RedmiBudsMac/RedmiBudsMacApp.swift → Sources/RedmiBudsMac/BudsManager.swift
- `.body` --calls--> `ContentView`  [INFERRED]
  Sources/RedmiBudsMac/RedmiBudsMacApp.swift → Sources/RedmiBudsMac/ContentView.swift
- `.body` --calls--> `ShaderBackgroundView`  [INFERRED]
  Sources/RedmiBudsMac/ContentView.swift → Sources/RedmiBudsMac/ShaderBackground.swift
- `.body` --references--> `BinauralPalette`  [EXTRACTED]
  Sources/RedmiBudsMac/ContentView.swift → Sources/RedmiBudsMac/GlassTheme.swift

## Import Cycles
- None detected.

## Communities (113 total, 41 thin omitted)

### Community 0 - "BudsManager"
Cohesion: 0.14
Nodes (14): IOBluetoothDevice, IOBluetoothRFCOMMChannel, IOBluetoothRFCOMMChannelDelegate, IOReturn, ObservableObject, BudsManager, .protectHdAudio, Data (+6 more)

### Community 1 - "GestureAction"
Cohesion: 0.07
Nodes (30): CaseIterable, Bool, BudsTab, atmosphere, gestures, .icon, .id, overview (+22 more)

### Community 2 - "View"
Cohesion: 0.11
Nodes (33): ClosedRange, .body, AtmosphereItemCard, .body, AtmosphereSectionView, .body, AtmosphereSliderRow, .body (+25 more)

### Community 3 - "UInt8"
Cohesion: 0.21
Nodes (9): BatteryLevel, RcspPacket, RCSPProtocol, RcspStreamParser, Bool, Data, Int, UInt16 (+1 more)

### Community 4 - "Coordinator"
Cohesion: 0.07
Nodes (31): Any, CFTimeInterval, Context, DispatchWorkItem, NSEvent, NSObject, NSObjectProtocol, NSPoint (+23 more)

### Community 5 - ".intersectMeshes"
Cohesion: 0.12
Nodes (4): cr, er, Fs(), ki()

### Community 7 - ".lockBuiltInMicrophone"
Cohesion: 0.23
Nodes (8): AudioDeviceID, Combine, CoreAudio, Foundation, IOBluetooth, AudioGuard, Bool, String

### Community 8 - "package_app.sh"
Cohesion: 0.57
Nodes (6): build_product_path(), install_binary(), read_version_env(), package_app.sh script, sign_frameworks(), verify_binary_arches()

### Community 9 - "compile_and_run.sh"
Cohesion: 0.83
Nodes (3): fail(), log(), compile_and_run.sh script

### Community 11 - "Redmi Buds 6 Play — macOS Pro Control (`RedmiBudsMac`)"
Cohesion: 0.05
Nodes (40): 1.1 Descoberta e Conexão RFCOMM (`BudsManager.swift`), 1.2 Estrutura do Frame RCSP (`RCSPProtocol.swift`), 1. Comunicação Bluetooth & Protocolo RCSP, 2. Proteção Áudio HD (`AudioGuard.swift`), 3.1 Resolução Segura sem Servidor HTTP (`BinauralSchemeHandler`), 3.2 `ResizableWebView` (Pass-through) e Ponte Swift ↔ JS, 3.3 Catálogo Completo (46 Entradas), 3. Motor de Shaders & Backgrounds (`ShaderBackground.swift` + `BinauralBg/`) (+32 more)

### Community 12 - "no"
Cohesion: 0.10
Nodes (15): ao(), eo(), go, ho(), io(), ja(), lo(), no() (+7 more)

### Community 13 - "ar"
Cohesion: 0.16
Nodes (4): ar, dr(), pr(), rr()

### Community 14 - "three.min.js"
Cohesion: 0.04
Nodes (19): bi(), Ga, Hi(), hr(), ir(), ji(), ki(), lr() (+11 more)

### Community 15 - "LiquidGlassCardModifier"
Cohesion: 0.14
Nodes (12): App, Content, Scene, .body, .body, BinauralPalette, LiquidGlassCardModifier, Bool (+4 more)

### Community 16 - "en"
Cohesion: 0.08
Nodes (12): ca, ci, co(), Da, v(), en, ka(), mn (+4 more)

### Community 18 - "n"
Cohesion: 0.13
Nodes (8): ze, er(), je, oi(), r(), parseTextures(), n(), xi()

### Community 19 - "us"
Cohesion: 0.17
Nodes (5): clone(), A(), kl, Ql, us()

### Community 20 - "gt"
Cohesion: 0.10
Nodes (15): dispose(), ei, s(), fi(), ni, pi(), p(), rt (+7 more)

### Community 21 - "ps"
Cohesion: 0.16
Nodes (18): G(), H(), O(), U(), ps(), B(), G(), I() (+10 more)

### Community 22 - "copy"
Cohesion: 0.05
Nodes (13): _a, Aa, copy(), cs, Do, fo(), hs, Rs (+5 more)

### Community 25 - ".copy"
Cohesion: 0.17
Nodes (4): he(), Lt, Ot, ur()

### Community 26 - ".invert"
Cohesion: 0.10
Nodes (7): _e(), qn, _s(), n(), _sceneToCubeUV(), updateMatrixWorld(), b()

### Community 27 - "String"
Cohesion: 0.14
Nodes (19): AppKit, Hashable, Identifiable, AtmosphereGridView, .filteredItems, ContentView, .activeBackgroundItem, Int (+11 more)

### Community 28 - ".multiplyScalar"
Cohesion: 0.06
Nodes (6): xt, ht(), Ne, setDirection(), setFromCamera(), wh()

### Community 29 - "sn"
Cohesion: 0.05
Nodes (11): an, cn, dn, fn, hn, ln, on, pn (+3 more)

### Community 30 - ".toJSON"
Cohesion: 0.10
Nodes (3): ac, Al, r()

### Community 32 - "ct"
Cohesion: 0.18
Nodes (3): ct(), es(), ns()

### Community 33 - "_"
Cohesion: 0.04
Nodes (41): _, ae(), at, bs(), bt(), ce(), ct(), dt (+33 more)

### Community 36 - ".constructor"
Cohesion: 0.11
Nodes (11): be(), Ie(), Jt, mt, Ne(), rn, l(), Se() (+3 more)

### Community 38 - "webgl-backgrounds.js"
Cohesion: 0.06
Nodes (62): buildStrandsPalette(), easePower2InOut(), flushSuspendedCallbacks(), getOptimizedDPR(), hexToRgb(), hexToRgbArr(), initAcidSquares(), initAntigravity() (+54 more)

### Community 40 - "ds"
Cohesion: 0.27
Nodes (9): ds(), F(), G(), k(), V(), z(), F(), z() (+1 more)

### Community 41 - "ol"
Cohesion: 0.09
Nodes (15): cl, hl, ii, load(), oc, ol, parse(), parseAnimations() (+7 more)

### Community 42 - ".dispatchEvent"
Cohesion: 0.12
Nodes (5): Re(), gs, ts(), v(), ys

### Community 45 - ".fromJSON"
Cohesion: 0.10
Nodes (3): dl, el, Rl

### Community 47 - "ke"
Cohesion: 0.10
Nodes (6): is, ke, rr, wt, ye(), Ys()

### Community 48 - "EqPreset"
Cohesion: 0.20
Nodes (10): EqPreset, balanced, enhanceBass, enhanceTreble, enhanceVoice, enhanceVolume, .icon, .id (+2 more)

### Community 49 - "se"
Cohesion: 0.06
Nodes (8): as(), S(), ia, is(), os(), se, M(), b()

### Community 50 - "constructor"
Cohesion: 0.11
Nodes (32): br(), constructor(), d(), u(), i(), y(), t(), gi() (+24 more)

### Community 51 - "Wn"
Cohesion: 0.21
Nodes (13): _allocateTargets(), _applyPMREM(), _blur(), _cleanup(), fromCubemap(), fromEquirectangular(), fromScene(), _fromTexture() (+5 more)

### Community 52 - "s"
Cohesion: 0.36
Nodes (4): s(), mo(), l(), po

### Community 53 - "wo"
Cohesion: 0.18
Nodes (3): jo, wo, xo

### Community 56 - "tn"
Cohesion: 0.05
Nodes (9): bo, dt(), $e(), Ke(), ms(), Qe(), ss(), tn (+1 more)

### Community 59 - "Kn"
Cohesion: 0.11
Nodes (4): fs, Jl, Kn, vl()

### Community 60 - "zl"
Cohesion: 0.22
Nodes (3): n(), parseShapes(), zl

### Community 61 - "bt"
Cohesion: 0.17
Nodes (4): bt, li(), Ra, Mt()

### Community 63 - "Ce"
Cohesion: 0.07
Nodes (6): Ee(), Te(), xe(), Ce, sh, Wl

### Community 66 - "Na"
Cohesion: 0.18
Nodes (5): Ba, Ko, Na, _o, to()

### Community 67 - "parseObject"
Cohesion: 0.09
Nodes (10): Ah, fa, fh, hh, $l, Mh, parseObject(), ta (+2 more)

### Community 68 - "Jr"
Cohesion: 0.22
Nodes (7): Vr(), Jr(), kr(), nr(), qr(), vr(), zr()

### Community 69 - "At"
Cohesion: 0.06
Nodes (4): me(), pe, At, fe

### Community 70 - ".getRenderList"
Cohesion: 0.14
Nodes (3): br, nr, zr

### Community 71 - "U"
Cohesion: 0.05
Nodes (17): ai(), ci(), di(), fi(), gi(), hi(), ii(), li() (+9 more)

### Community 75 - "q"
Cohesion: 0.33
Nodes (3): p(), q, zi()

### Community 76 - "ws"
Cohesion: 0.15
Nodes (15): bs, C(), f(), m(), mt(), _t, ws(), At() (+7 more)

### Community 77 - "bind"
Cohesion: 0.33
Nodes (4): bind(), bindSkeletons(), getValue(), parseSkeletons()

### Community 81 - "sr"
Cohesion: 0.16
Nodes (12): v(), H, J, nn(), sr(), C(), et(), j() (+4 more)

### Community 82 - "Tt"
Cohesion: 0.40
Nodes (3): Et, Tt(), Zh()

### Community 85 - "qh"
Cohesion: 0.33
Nodes (7): compileCubemapShader(), compileEquirectangularShader(), _compileMaterial(), $h(), Kh(), qh(), tu()

### Community 86 - "pt"
Cohesion: 0.09
Nodes (10): bi(), _i(), pn, pt, Si(), Ti(), vi(), xn (+2 more)

### Community 94 - "Lc"
Cohesion: 0.08
Nodes (4): bc, getInput(), getOutput(), Lc

### Community 95 - "$c"
Cohesion: 0.67
Nodes (4): $c(), intersectObject(), intersectObjects(), Kc()

### Community 109 - "tn"
Cohesion: 0.15
Nodes (6): fr(), A(), E(), m(), ns(), tn

### Community 114 - ".applyMatrix4"
Cohesion: 0.07
Nodes (5): ri(), ai, Ea(), jt(), h()

### Community 123 - "V"
Cohesion: 0.09
Nodes (3): De(), qi(), V

### Community 130 - "W"
Cohesion: 0.09
Nodes (7): Ds(), it, on, or, St, un, W

### Community 136 - ".z"
Cohesion: 0.08
Nodes (4): Gs(), Hs(), qs(), Xs()

### Community 140 - ".intersectsTriangle"
Cohesion: 0.07
Nodes (11): ft, gt, ht, ji(), kt(), mr, tr, R() (+3 more)

## Knowledge Gaps
- **98 isolated node(s):** `PackageDescription`, `CoreAudio`, `IOBluetooth`, `Combine`, `overview` (+93 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 737 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **41 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ws()` connect `ws` to `W`, `Lt`, `.intersectsTriangle`, `three.min.js`, `en`, `n`, `us`, `gt`, `ps`, `copy`, `yo`, `.invert`, `.multiplyScalar`, `.dispatchEvent`, `se`, `constructor`, `vt`, `tn`, `bt`, `Ce`, `xs`, `q`, `bind`, `St`, `sr`, `Tt`, `Tt`, `.apply`, `.update`, `.applyMatrix4`?**
  _High betweenness centrality (0.183) - this node is a cross-community bridge._
- **Why does `_` connect `_` to `W`, `.intersectMeshes`, `.z`, `.intersectsTriangle`, `ar`, `n`, `.copy`, `.invert`, `.multiplyScalar`, `le`, `en`, `.constructor`, `re`, `webgl-backgrounds.js`, `.dispatchEvent`, `ke`, `.x`, `gr`, `Ce`, `Jr`, `At`, `.getRenderList`, `U`, `q`, `sr`, `pt`, `.getExtension`, `.update`, `.expandByObject`, `tn`, `ks`, `.applyMatrix4`, `V`?**
  _High betweenness centrality (0.173) - this node is a cross-community bridge._
- **Why does `Lt` connect `Lt` to `three.min.js`, `en`, `n`, `gt`, `copy`, `.invert`, `.multiplyScalar`, `sn`, `ml`, `jn`, `re`, `.constructor`, `.dispatchEvent`, `ls`, `pt`, `.isEmpty`, `se`, `constructor`, `s`, `Ce`, `rh`, `At`, `ws`, `.getX`, `Yl`, `.applyMatrix4`?**
  _High betweenness centrality (0.063) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `ws()` (e.g. with `L()` and `R()`) actually correct?**
  _`ws()` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PackageDescription`, `CoreAudio`, `IOBluetooth` to the rest of the system?**
  _98 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `BudsManager` be split into smaller, more focused modules?**
  _Cohesion score 0.13903743315508021 - nodes in this community are weakly interconnected._
- **Should `GestureAction` be split into smaller, more focused modules?**
  _Cohesion score 0.07311827956989247 - nodes in this community are weakly interconnected._