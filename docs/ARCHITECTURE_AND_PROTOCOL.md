# Arquitetura, Protocolo RCSP e Motor WebGL (`RedmiBudsMac`)

Documentação técnica detalhada dos subsistemas internos do `RedmiBudsMac`: comunicação Bluetooth RCSP, proteção de codec CoreAudio, ponte WebKit/WebGL2 e empacotamento macOS.

---

## 1. Comunicação Bluetooth & Protocolo RCSP

### 1.1 Descoberta e Conexão RFCOMM (`BudsManager.swift`)
1. `BudsManager.init()` verifica o microfone padrão (`AudioGuard`), dispara `connectAndSync()` e inicia um `Timer` periódico de **20 segundos** (`startPolling()`).
2. `findTargetDevice()` busca nos dispositivos pareados do `IOBluetoothDevice.pairedDevices()` o primeiro cujo nome contenha `"Redmi Buds 6 Play"`, com fallback para o endereço `00-13-D6-F6-39-4B`.
3. Caso não esteja conectado no nível ACL, a conexão roda em `btQueue` dedicada (`openConnection()`), evitando bloquear a `@MainActor`.
4. `openSppChannel(on:)` consulta o registro SDP para o UUID de 128 bits:
   ```text
   0000FD2D-0000-1000-8000-00805F9B34FB
   ```
   Se o SDP não retornar canal, usa o canal RFCOMM padrão `6` e abre o canal assíncrono (`openRFCOMMChannelAsync`) com `BudsManager` como `IOBluetoothRFCOMMChannelDelegate` (`rfcommChannelOpenComplete`), usando `writeAsync` para envios sem travar a UI.
5. Ao conectar, `refreshAll()` dispara em sequência escalonada (0 ms, 150 ms, 300 ms, 450 ms):
   - `sendTargetInfo()` (`opcode 0x02`)
   - `sendReadConfig(0x0007)` (EQ)
   - `sendReadConfig(0x0002)` (Gestos)
   - `sendReadConfig(0x002F)` (Baixa Latência)

### 1.2 Estrutura do Frame RCSP (`RCSPProtocol.swift`)
```text
+--------+--------+--------+--------+--------+--------+---------+--------+
| 3 bytes         | 1 byte | 1 byte | 2 bytes (BE)    | N bytes | 1 byte |
| Header          | Flags  | Opcode | Payload Length  | Body    | End    |
| FE DC BA        | 0xC4   | op     | count(counter+  | counter | 0xEF   |
|                 |        |        | payload)        | + data  |        |
+--------+--------+--------+--------+--------+--------+---------+--------+
```

- **Parser de Fluxo (`RcspStreamParser`)**: acumula bytes recebidos de `rfcommChannelData`, localiza o prefixo `FE DC BA`, valida `payloadLen <= 1024` e verifica o terminador `0xEF` antes de emitir `RcspPacket`.
- **Opcodes Tratados**:
  - `0x02` (resposta, `!isCommand`) e `0x0E` (notificação, `isCommand`): campos TLV (`len | kind | value`):
    - `0x00`: Nome UTF-8 do dispositivo (quando em `0x02`); em `0x0E`, chave de bateria `0x00`.
    - `0x01`: Versão do firmware em 2 bytes BCD/nibble (`a >> 4 . a & 0xF . b >> 4 . b & 0xF`).
    - `0x03`: VID (2 bytes BE) e PID (2 bytes BE) formatados como `0xXXXX / 0xXXXX`.
    - `0x07` (em `0x02`) ou `0x00` (em `0x0E`): Array de até 3 bytes `[Esquerdo, Direito, Case]`.
  - `0xF3` (resposta de leitura) e `0xF1` (notificação de alteração): registros LTV (`len | configId_hi | configId_lo | value`):
    - `0x0007`: 1 byte com `EqPreset.rawValue`.
    - `0x002F`: 1 byte (`!= 0` para Baixa Latência ativa).
    - `0x0002`: múltiplos de 3 bytes `[GestureType, LeftAction, RightAction]`.
- **Decodificação de Bateria (`BatteryLevel.decode`)**:
  - `0xFF` → `nil` (fone/case ausente ou indisponível).
  - Bit mais significativo (`raw >= 128`) indica `charging = true`; percentual real = `raw - 128`.
  - Valores válidos: `0...100`.

---

## 2. Proteção Áudio HD (`AudioGuard.swift`)

No macOS, ao ativar o microfone de um fone Bluetooth, o sistema chaveia o link de **A2DP (alta fidelidade estéreo)** para **HFP/SCO (16 kHz mono)**, degradando drasticamente a qualidade sonora.

`AudioGuard.lockBuiltInMicrophone()`:
1. Lista todos os dispositivos via `kAudioHardwarePropertyDevices` no `kAudioObjectSystemObject`.
2. Filtra dispositivos com streams de entrada (`kAudioDevicePropertyStreams` em `kAudioObjectPropertyScopeInput > 0`).
3. Identifica o microfone nativo verificando `kAudioDevicePropertyTransportType == kAudioDeviceTransportTypeBuiltIn` ou nome contendo `"MacBook"`.
4. Define o dispositivo encontrado como entrada padrão global (`kAudioHardwarePropertyDefaultInputDevice`).

---

## 3. Motor de Shaders & Backgrounds (`ShaderBackground.swift` + `BinauralBg/`)

### 3.1 Resolução Segura sem Servidor HTTP (`BinauralSchemeHandler`)
Como `webgl-backgrounds.js` utiliza **ES Modules** (`import { ... } from './ogl.js'`), o WebKit bloqueia carregamentos via esquema `file://` por políticas de CORS. Para resolver isso de forma 100% offline, segura e nativa:
- Registra-se o esquema customizado `binaural://` via `WKWebViewConfiguration.setURLSchemeHandler(_:forURLScheme:)`.
- `BinauralSchemeHandler` localiza a pasta `BinauralBg` tanto em `Bundle.module` (execução via `swift run`) quanto em `Bundle.main` (execução via `RedmiBudsMac.app`).
- O handler valida que o caminho padronizado permanece dentro de `baseDir` (proteção contra path traversal), atribui o MIME Type correto (`text/html`, `application/javascript`, `image/jpeg`, `image/webp`, etc.), injeta `Access-Control-Allow-Origin: *` e rastreia tasks canceladas via `webView(_:stop:)`.

### 3.2 `ResizableWebView` (Pass-through) e Ponte Swift ↔ JS
- **Pass-through total**: `override func hitTest(_ point: NSPoint) -> NSView? { nil }` impede que a camada de fundo capture cliques, rolagens ou foco destinados à UI SwiftUI, enquanto `setFrameSize` dispara `resize` e `retriggerOnResize` ao receber dimensões válidas.
- **Sinal determinístico `ready` + fundo `#080303`**: a camada WebView usa `layer.backgroundColor = #080303` para evitar flash branco no boot, e o `bg-engine.html` envia `{ ready: true }` via `bgStatus` assim que o módulo ES (`ogl.js` + `webgl-backgrounds.js`) conclui o boot.
- **Interatividade reativa sem bloqueio**: um monitor local (`NSEvent.addLocalMonitorForEvents(matching: [.mouseMoved])`) encaminha coordenadas normalizadas à janela em até ~24 Hz via `window.RedmiBgEngine.dispatchPointer(nx, ny)`, alimentando shaders interativos (`ferrofluid`, `liquidether`, `orb`, `evileye`, `radar`, `ripplegrid`, `balatro`, etc.).
- **Economia de GPU/CPU por oclusão**: ao receber `NSWindow.didChangeOcclusionStateNotification`, quando a janela não está visível, chama `window.RedmiBgEngine.setPaused(true)`, que define `window.__PAUSE_WEBGL_SHADERS__ = true`, suspende `requestAnimationFrame`, pausa vídeos e limpa timers.
- **Telemetria reversa (`bgStatus`)**: o JS envia `{ category, resolved, shader }` via `WKScriptMessageHandler` sempre que o fundo muda (essencial para exibir o shader atual na sidebar durante os modos `galaxybits` e `random`).

### 3.3 Catálogo Completo (46 Entradas)
- **Modos Especiais (3)**: `random`, `video`, `api`
- **Galerias Fotográficas Locais (5)**: `gym` (14 fotos), `flowers` (8 fotos), `red` (7 fotos), `soft` (20 fotos), `motivation` (17 fotos)
- **Shaders WebGL/OGL/Three.js/Canvas2D (38)**:
  - Rotativo: `galaxybits` (alterna continuamente entre os 37 shaders no intervalo configurado)
  - Individuais (37): `softaurora`, `particles`, `ghostfibers`, `plasmawave`, `strands`, `siderays`, `beams`, `floatinglines`, `silk`, `radar`, `ripplegrid`, `pixelblast`, `magicrings`, `gridscan`, `liquidchrome`, `linewaves`, `ferrofluid`, `dither`, `darkveil`, `webthreads`, `topography`, `balatro`, `faultyterminal`, `morphslider`, `antigravity`, `aurora`, `letterglitch`, `plasma`, `liquidether`, `orb`, `prism`, `prismaticburst`, `lightning`, `evileye`, `lighttunnel`, `ancidsquares`, `moltenmetal`.

---

## 4. Pipeline de Build e Empacotamento (`Scripts/`)

- **`Scripts/package_app.sh`**:
  1. Lê `MARKETING_VERSION` e `BUILD_NUMBER` de `version.env`.
  2. Compila com `swift build -c release` para a arquitetura alvo (`arm64` / `x86_64` / universal).
  3. Monta `RedmiBudsMac.app/Contents/{MacOS,Resources,Frameworks}` e gera `Info.plist` incluindo `CFBundleIconFile=Icon` e `NSBluetoothAlwaysUsageDescription`.
  4. Copia `Sources/RedmiBudsMac/Resources/.`, bundles `*.bundle` do SwiftPM e `Icon.icns`.
  5. Limpa atributos estendidos (`xattr -cr`, remove `._*`) e assina via `codesign`.
- **`Scripts/compile_and_run.sh`**:
  1. Encerra instâncias em execução de `RedmiBudsMac`.
  2. Executa `package_app.sh release` com `SIGNING_MODE=adhoc`.
  3. Abre o `.app` via `open` e valida a subida do processo.
