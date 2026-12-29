# Redmi Buds 6 Play — macOS Pro Control (`RedmiBudsMac`)

Aplicativo nativo para **macOS 14+** em **SwiftUI**, **IOBluetooth**, **CoreAudio** e **WebKit/WebGL2** para controle completo dos fones **Redmi Buds 6 Play (M2420E1)** via protocolo **RCSP sobre Bluetooth RFCOMM/SPP**, equipado com interface **Liquid Glass** e o motor visual completo de **37 shaders WebGL/OGL/Three.js/Canvas2D + 5 galerias + 3 modos** do projeto Binaural Pro.

---

## Sumário

1. [Visão Geral e Recursos](#visão-geral-e-recursos)
2. [Arquitetura Ponta a Ponta](#arquitetura-ponta-a-ponta)
3. [Estrutura do Projeto](#estrutura-do-projeto)
4. [Guia Rápido da Interface](#guia-rápido-da-interface)
5. [Motor Visual de Shaders & Backgrounds](#motor-visual-de-shaders--backgrounds)
6. [Protocolo RCSP & Proteção de Áudio HD](#protocolo-rcsp--proteção-de-áudio-hd)
7. [Compilação, Empacotamento e Execução](#compilação-empacotamento-e-execução)
8. [Documentação Detalhada](#documentação-detalhada)

---

## Visão Geral e Recursos

- **Telemetria de Bateria em Tempo Real**: leitura dos níveis dos fones **Esquerdo (E)**, **Direito (D)** e **Case** (com indicador de carregamento via flag bit `128`).
- **Equalizador no Chip (`0x0007`)**: gravação e sincronização direta de 5 perfis (`Som balanceado`, `Aprimorar graves`, `Aprimorar agudos`, `Melhorar voz`, `Aumentar volume`).
- **Mapeamento Independente de Gestos (`0x0002`)**: configuração separada por lado (E/D) para `Toque duplo`, `Toque triplo`, `Manter pressionado` e `Toque único`.
- **Baixa Latência / Modo Jogo (`0x002F`)**: ativação e consulta de sincronia de baixa latência no chip.
- **Proteção Áudio HD (`AudioGuard`)**: trava automaticamente a entrada padrão do macOS no microfone integrado (`BuiltIn` / `MacBook`) via CoreAudio para impedir a queda do codec Bluetooth A2DP estéreo para HFP 16 kHz mono.
- **Navegação por Teclado Estilo Binaural Pro (`KeyboardNavigation`)**: setinhas (`↑ ↓ ← →`) com navegação espacial 2D na grade de Backgrounds, `Tab` (Sidebar ↔ Detalhes), `Enter` contextual (incl. edição inline de gestos com 1 único envio RCSP), `Esc` hierárquico (cancelar edição → limpar busca → voltar à Sidebar → `Visão Geral`), `Shift + ←/→` (`5×`) em sliders e anel `.keyboardFocusRing`.
- **MenuBarExtra Integrado**: exibição contínua da menor bateria na barra de menus do macOS com troca rápida de EQ, Baixa Latência e sincronização.
- **Atmosfera Visual Completa (Binaural Pro)**: 38 opções na aba Shaders (`galaxybits` rotativo + 37 shaders individuais), 5 galerias fotográficas locais (66 imagens em bundle) e 3 modos especiais, com controles ao vivo de **Desfoque (0–25 px)**, **Escurecimento (0–90%)** e **Rotação Automática (5–200 s)**.

---

## Arquitetura Ponta a Ponta

```mermaid
flowchart LR
    UI["ContentView & MenuBarExtra (SwiftUI)"] -->|"Comandos / @Published"| BM["BudsManager (@MainActor)"]
    BM -->|"Frames RCSP"| RCSP["RCSPProtocol & RcspStreamParser"]
    BM -->|"RFCOMM ch 6 / UUID FD2D"| BT["IOBluetoothDevice & Channel"]
    BM -->|"Trava Microfone"| AG["AudioGuard (CoreAudio)"]
    UI -->|"categoryId, blur, dim, speed"| SBV["ShaderBackgroundView (NSViewRepresentable)"]
    SBV -->|"binauralbg:// scheme"| WK["NonInteractiveWebView (WKWebView)"]
    WK -->|"Carrega módulos ES"| ENG["bg-engine.html + webgl-backgrounds.js"]
    ENG -->|"status bgStatus"| SBV
```

---

## Estrutura do Projeto

```text
RedmiBudsMac/
├── Package.swift                                  # Manifesto SwiftPM (macOS 14+, WebKit, IOBluetooth, CoreAudio, Metal)
├── version.env                                    # MARKETING_VERSION=1.0.0 e BUILD_NUMBER=1
├── Icon.icns                                      # Ícone nativo macOS (16x16 até 1024x1024)
├── Scripts/
│   ├── compile_and_run.sh                         # Mata instâncias, empacota e inicia o .app
│   └── package_app.sh                             # Compila, gera Info.plist, copia Resources e assina
├── Sources/RedmiBudsMac/
│   ├── RedmiBudsMacApp.swift                      # Entrypoint (@main), Window única e MenuBarExtra
│   ├── ContentView.swift                          # Shell principal, Sidebar, 5 abas e cards Liquid Glass
│   ├── KeyboardNavigation.swift                   # Navegação espacial por setinhas, Tab, Enter e Esc (estilo Binaural Pro)
│   ├── GlassTheme.swift                           # Paleta BinauralPalette, .liquidGlassCard e .keyboardFocusRing
│   ├── BudsManager.swift                          # Gerenciador Bluetooth SPP/RFCOMM e estado reativo
│   ├── RCSPProtocol.swift                         # Codec de frames FE DC BA, enums e RcspStreamParser
│   ├── AudioGuard.swift                           # Proteção CoreAudio contra fallback HFP 16 kHz
│   ├── ShaderBackground.swift                     # Catálogo (46 itens), BinauralSchemeHandler e ponte WKWebView
│   └── Resources/BinauralBg/
│       ├── bg-engine.html                         # Host HTML5/CSS do motor de camadas e bridge JS
│       ├── js/ogl.js                              # Biblioteca WebGL OGL (ES Module)
│       ├── js/vendor/three.min.js                 # Three.js minificado para shaders 3D
│       ├── js/webgl-backgrounds.js                # Implementação dos 37 shaders animados
│       └── backgrounds/                           # 66 imagens locais (gym, flowers, red, soft, motivation)
├── docs/
│   ├── INTERFACE_GUIDE.md                         # Documentação completa da interface e fluxos de UI
│   └── ARCHITECTURE_AND_PROTOCOL.md               # Especificação RCSP, AudioGuard e Engine WebGL
└── graphify-out/                                  # Mapa estrutural Graphify do projeto
```

---

## Guia Rápido da Interface

A janela principal (`minWidth: 820, minHeight: 640`, estilo `.hiddenTitleBar`, tema escuro forçado) é dividida em **Sidebar fixa (`215 px`)**, **Área de Detalhes rolável** e **Plano de Fundo GPU em tela cheia**:

| Aba (`BudsTab`) | Ícone | Função Principal |
| :--- | :--- | :--- |
| **Visão Geral** | `earbuds` | Cartões de bateria (E, D, Case) e resumo rápido (EQ ativo, Baixa Latência, Entrada de Áudio) |
| **Efeitos Sonoros** | `slider.horizontal.3` | Seleção dos 5 presets de EQ gravados diretamente na memória do fone |
| **Gestos** | `hand.tap` | Pickers independentes (Esquerdo / Direito) para 4 tipos de toque × 8 ações |
| **Atmosfera** | `sparkles` | Catálogo completo de 46 atmosferas (38 shaders, 5 galerias, 3 modos), busca e sliders |
| **Configurações** | `gearshape` | Toggles de Baixa Latência e Proteção Áudio HD + ficha técnica do hardware (`M2420E1`) |

Consulte todos os detalhes visuais, estados e componentes em [`docs/INTERFACE_GUIDE.md`](docs/INTERFACE_GUIDE.md).

---

## Motor Visual de Shaders & Backgrounds

O motor embarcado replica integralmente os backgrounds do **Binaural Pro** sem abrir portas HTTP locais nem depender de servidores externos:

- **38 entradas em Shaders**: `galaxybits` (`Todos os 37 Shaders` em rotação contínua) + 37 shaders individuais (`softaurora`, `particles`, `ghostfibers`, `plasmawave`, `strands`, `siderays`, `beams`, `floatinglines`, `silk`, `radar`, `ripplegrid`, `pixelblast`, `magicrings`, `gridscan`, `liquidchrome`, `linewaves`, `ferrofluid`, `dither`, `darkveil`, `webthreads`, `topography`, `balatro`, `faultyterminal`, `morphslider`, `antigravity`, `aurora`, `letterglitch`, `plasma`, `liquidether`, `orb`, `prism`, `prismaticburst`, `lightning`, `evileye`, `lighttunnel`, `ancidsquares`, `moltenmetal`).
- **5 Galerias Fotográficas Locais**: `gym` (14), `flowers` (8), `red` (7), `soft` (20) e `motivation` (17).
- **3 Modos Especiais**: `random` (`Aleatório Inteligente`), `video` (`Cinematic Video`) e `api` (`API Background`).
- **Ajustes Persistentes (`@AppStorage`)**:
  - `binaural_wallpaper_category` (padrão `"strands"`)
  - `binaural_bg_blur` (`0` a `25` px, padrão `0`)
  - `binaural_bg_dim` (`0` a `90`%, padrão `30`)
  - `binaural_bg_speed` (`5` a `200` s, padrão `10`)

---

## Protocolo RCSP & Proteção de Áudio HD

- **Transporte**: Bluetooth Classic RFCOMM / SPP utilizando UUID `0000FD2D-0000-1000-8000-00805F9B34FB` (canal padrão `6` se não resolvido pelo SDP).
- **Formato de Frame**: `FE DC BA` + `flags (0xC4)` + `opcode` + `len (2 bytes BE)` + `counter + payload` + `0xEF`.
- **Registros Suportados**:
  - `0x02` / `0x0E`: Nome (`0x00`), Versão Firmware (`0x01`), VID/PID (`0x03`), Bateria (`0x07` / `0x00`).
  - `0xF1` / `0xF2` / `0xF3`: Leitura, escrita e notificação de configurações (`0x0002` Gestos, `0x0007` EQ, `0x002F` Baixa Latência).
- **Proteção Áudio HD**: Quando `protectHdAudio` está ativo, `AudioGuard.lockBuiltInMicrophone()` força o `kAudioHardwarePropertyDefaultInputDevice` para o microfone interno do Mac no início, a cada sincronização e a cada ciclo de polling de 20s.

Consulte a especificação completa de bytes e fluxos em [`docs/ARCHITECTURE_AND_PROTOCOL.md`](docs/ARCHITECTURE_AND_PROTOCOL.md).

---

## Compilação, Empacotamento e Execução

### Pré-requisitos
- macOS 14.0+ (Sonoma ou superior)
- Xcode Command Line Tools / Swift 5.9+
- Fones **Redmi Buds 6 Play** pareados previamente nos Ajustes de Bluetooth do macOS

### Compilar via SwiftPM
```bash
swift build -c release
```

### Empacotar `.app` completo e executar
```bash
APP_NAME=RedmiBudsMac BUNDLE_ID=com.mateus.RedmiBudsMac ./Scripts/compile_and_run.sh
```

> O script `compile_and_run.sh` encerra instâncias anteriores, executa `Scripts/package_app.sh release`, injeta `Icon.icns`, copia `Sources/RedmiBudsMac/Resources` e `RedmiBudsMac_RedmiBudsMac.bundle`, gera o `Info.plist` com `NSBluetoothAlwaysUsageDescription`, aplica assinatura `adhoc` com `codesign` e abre o `RedmiBudsMac.app`.

---

## Documentação Detalhada

- [Guia Completo da Interface (`docs/INTERFACE_GUIDE.md`)](docs/INTERFACE_GUIDE.md)
- [Arquitetura, Protocolo RCSP e Motor WebGL (`docs/ARCHITECTURE_AND_PROTOCOL.md`)](docs/ARCHITECTURE_AND_PROTOCOL.md)
