# Guia Completo da Interface (`RedmiBudsMac`)

Este documento descreve **ponta a ponta** toda a interface gráfica do `RedmiBudsMac`, incluindo a barra de menus (`MenuBarExtra`), a janela principal (`ContentView`), todos os componentes visuais (`LiquidGlassCardModifier`), bindings de estado e interações do usuário.

---

## 1. Cena Principal e Barra de Menus (`RedmiBudsMacApp.swift`)

O ponto de entrada `@main struct RedmiBudsMacApp` instancia um único `@StateObject private var manager = BudsManager()` compartilhado entre duas cenas SwiftUI:

### 1.1 `Window("Redmi Buds 6 Play", id: "main")`
- Cena de janela única (`LSUIElement = false`), aberta e focada imediatamente ao iniciar ou reabrir o app.
- Renderiza `ContentView(manager: manager)`.
- Estilo de janela: `.windowStyle(.hiddenTitleBar)`.
- Tamanho inicial padrão: `820 × 640 pt` (mínimo `820 × 640 pt`), centralizada.
- Tema de cor fixo: `.preferredColorScheme(.dark)`.

### 1.2 `MenuBarExtra`
- **Rótulo na Barra de Menus**:
  - Conectado (E e D disponíveis): exibe ícone `earbuds` + menor porcentagem (`min(left, right)%`).
  - Desconectado / sem leitura: exibe ícone `earbuds` + texto `Buds`.
- **Itens do Menu Suspenso**:
  1. Nome do dispositivo (`manager.deviceName`) e texto de status (`manager.statusText`).
  2. Linha de bateria consolidada: `Bateria: E X% • D Y% • Case Z%` (ou `Bateria: indisponível`).
  3. Submenu **Equalizador (`manager.selectedEq.title`)**: lista os 5 presets de `EqPreset` (desabilitado se `!manager.isConnected`).
  4. **Toggle `Baixa Latência`**: alterna `manager.setLowLatency(_:)` (desabilitado se `!manager.isConnected`).
  5. **Botão `Abrir Painel Completo`**: chama `NSApp.activate(ignoringOtherApps: true)` e `openWindow(id: "main")`.
  6. **Botão `Sincronizar`**: aciona `manager.refreshAll()`.
  7. **Botão `Sair`**: encerra o processo com `NSApp.terminate(nil)`.

---

## 2. Sistema de Design Liquid Glass (`GlassTheme.swift`)

### 2.1 Paleta `BinauralPalette`
| Token | Cor / Hex aproximado | Uso |
| :--- | :--- | :--- |
| `bgBase` | `#080303` | Fundo base do app e fallback antes do WebGL |
| `accentRed` | `#FF1E27` | Destaque principal, botões ativos, anéis e sliders |
| `accentRedGlow` | `#FF1E27` (55% alfa) | Sombra/brilho de cards selecionados |
| `accentGreen` | `#30D158` | Indicador conectado, raio de carga e bateria > 20% |
| `accentOrange` | `#FF9500` | Indicador de status desconectado / aviso |
| `glassTint` | `rgb(20, 6, 10)` (38% alfa) | Preenchimento translúcido sobre `.ultraThinMaterial` |
| `glassBorder` | Branco 14% alfa | Borda padrão de cartões |
| `glassHighlight` | Branco 22% alfa | Reflexo especular superior esquerdo |

### 2.2 Modificador `.liquidGlassCard(cornerRadius:isSelected:)`
Aplica em camadas:
1. Material nativo `.ultraThinMaterial` recortado em `RoundedRectangle(cornerRadius, style: .continuous)`.
2. Camada de tintura: `accentRed` a 16% quando `isSelected == true`, ou `glassTint` quando `false`.
3. Borda com `LinearGradient` diagonal (`topLeading` → `bottomTrailing`) simulando refração de borda em vidro.
4. Sombra projetada colorida (`accentRedGlow` a 35% se selecionado) ou neutra (`black` a 38%).

---

## 3. Estrutura da Janela Principal (`ContentView.swift`)

A tela principal utiliza um `ZStack`:
- **Camada 0 (Fundo)**: `ShaderBackgroundView` cobrindo toda a área (`.ignoresSafeArea()`), pass-through para eventos de mouse.
- **Camada 1 (Conteúdo)**: `HStack(spacing: 14)` com `padding(16)` contendo `sidebarView` à esquerda e `detailView` à direita.

### 3.1 Sidebar (`sidebarView` — largura fixa `215 pt`)
1. **Cabeçalho de Marca**:
   - Ícone `waveform.circle.fill` em `accentRed`.
   - Título `REDMI BUDS` e subtítulo `6 PLAY • PRO UI`.
2. **Menu de Navegação (`BudsTab.allCases`)**:
   - Botões para as 5 abas (`Visão Geral`, `Efeitos Sonoros`, `Gestos`, `Atmosfera`, `Configurações`).
   - Transição animada com `.spring(response: 0.25, dampingFraction: 0.85)`.
   - Estado selecionado recebe fundo `accentRed` 22% e borda `accentRed` 55%.
3. **Widget Inferior `ATMOSFERA`**:
   - Exibe o rótulo `liveDisplayName` (se o modo ativo for `galaxybits` ou `random`, mostra o emoji do modo seguido pelo nome do shader sorteado em tempo real!).
   - Botão de ícone `shuffle` no canto superior direito do card: chama `randomizeBackground()` imediatamente.
   - Clicar no card navega direto para a aba **Atmosfera**.

### 3.2 Cabeçalho Dinâmico (`headerCard` no topo de `detailView`)
Presente em todas as abas:
- Avatar circular (`52 × 52 pt`) com ícone `earbuds` e anel vermelho quando `manager.isConnected`.
- Nome do dispositivo (`manager.deviceName`) e ponto de status (verde conectado / laranja desconectado) + `manager.statusText`.
- **Ações**:
  - Botão primário `Sincronizar` (quando conectado) ou `Conectar` (quando desconectado), desabilitado enquanto `manager.isConnecting == true`.
  - Botão secundário `Desconectar` (visível apenas quando `manager.isConnected == true`).

---

## 4. Detalhamento das 5 Abas

### 4.1 Aba `Visão Geral` (`BudsTab.overview`)
1. **Seção `Bateria` (`batterySection`)**:
   - 3 `BatteryCard` lado a lado: `Esquerdo (E)`, `Direito (D)`, `Case`.
   - Cada card exibe porcentagem monoespaçada (`XX%` ou `—`), `ProgressView` (vermelho se `<= 20%`, verde se `> 20%`) e ícone `bolt.fill` quando `charging == true`.
   - Nota explicativa: a case reporta porcentagem quando ao menos 1 fone está encaixado com a tampa aberta.
2. **Seção `Resumo Rápido` (`quickControlsSection`)**:
   - 3 `QuickStatCard`: `EQ Ativo` (`manager.selectedEq.title`), `Baixa Latência` (`Ativada` / `Desativada`) e `Entrada de Áudio` (`manager.currentInputMic`).

### 4.2 Aba `Efeitos Sonoros` (`BudsTab.sound`)
- Título `Equilíbrio de Som (EQ no Chip)` e explicação de gravação na memória via RCSP.
- Lista vertical dos 5 presets (`EqPreset.allCases`):
  - `Som balanceado` (`id = 0`)
  - `Aprimorar graves` (`id = 5`)
  - `Aprimorar agudos` (`id = 6`)
  - `Melhorar voz` (`id = 1`)
  - `Aumentar volume` (`id = 7`)
- Cada item mostra ícone, título, subtítulo descritivo e `checkmark.circle.fill` quando ativo. Desabilitado se `!manager.isConnected`.

### 4.3 Aba `Gestos` (`BudsTab.gestures`)
- Lista das 4 categorias de toque (`doubleTap`, `tripleTap`, `longPress`, `singleTap`).
- Cada linha possui 2 `Picker`s independentes: **Esquerdo (`E`)** e **Direito (`D`)**, cada um com as 8 ações de `GestureAction`:
  - `Assistente de voz` (`0`)
  - `Reproduzir / Pausar` (`1`)
  - `Faixa anterior` (`2`)
  - `Próxima faixa` (`3`)
  - `Aumentar volume` (`4`)
  - `Diminuir volume` (`5`)
  - `Baixa latência` (`7`)
  - `Nenhuma ação` (`8`)
- Alterações gravam imediatamente no fone (`configId = 0x0002`) e releem a configuração após `250 ms`.

### 4.4 Aba `Atmosfera` (`BudsTab.atmosphere`)
Interface nativa equivalente ao modal **Shaders & Backgrounds** do Binaural Pro:
1. **Cabeçalho da Seção**:
   - Botão **Avançar** (`forward.end.fill`): incrementa `cycleTrigger` para avançar para o próximo shader (em shaders individuais ou `galaxybits`), próxima foto da galeria ou próximo sorteio (em `random`).
   - Botão **Sortear Agora** (`shuffle`): escolhe aleatoriamente qualquer shader ou galeria local (`randomPoolItem()`), atualiza a aba correspondente e ativa imediatamente.
2. **Abas de Categoria + Busca**:
   - Botões segmentados com contador dinâmico: `Shaders (37)`, `Galerias (5)`, `Modos (4)`.
   - Campo de busca `Filtrar shader ou tema...`: quando preenchido, filtra globalmente por `name`, `id` ou `desc` entre todos os 46 itens; exibe estado vazio amigável se nada corresponder e botão `✕` para limpar.
3. **Grade Adaptativa (`LazyVGrid`, mínimo `175 pt`)**:
   - Cards individuais com emoji, nome, descrição curta e LED indicador (vermelho quando ativo, translúcido quando inativo).
4. **Painel de Sliders (`AtmosphereSliderRow`)**:
   - **Desfoque (Blur)**: `0` a `25 px` (passo `1`).
   - **Escurecimento**: `0%` a `90%` (passo `1`).
   - **Rotação Automática**: `5s` a `200s` (passo `1`).

### 4.5 Aba `Configurações` (`BudsTab.settings`)
1. **Configurações Adicionais (`optionsSection`)**:
   - **Toggle `Baixa latência (Modo Jogo)`**: ativa/desativa sincronia de baixa latência no chip (`0x002F`, desabilitado se desconectado).
   - **Toggle `Proteção Áudio HD (Travar Microfone do Mac)`**: exibe a entrada de áudio atual (`manager.currentInputMic`) e ativa o travamento automático no microfone embutido.
2. **Sobre os Fones & Guia Rápido (`aboutSection`)**:
   - `Modelo`: `M2420E1 (Redmi Buds 6 Play)`
   - `Versão do Firmware`: `manager.firmwareVersion`
   - `Endereço MAC`: `manager.macAddress`
   - `USB / BT ID`: `manager.vidPidText`
   - `LED da Case (USB-C)`: `Branco fixo = carregando · Apagado = 100%`
   - `Carregamento Rápido`: `10 min na case = até 3 h (case >= 35%)`

### 4.6 Rodapé (`footerInfo`)
Exibe permanentemente na base da área de detalhes:
- À esquerda: `Firmware: X • MAC: XX:XX:XX:XX:XX:XX`
- À direita: quando a navegação por teclado está ativa, exibe o guia contextual (`↑↓←→ navegar • Enter confirmar • Esc voltar` ou `↑↓←→ escolher • Enter salvar • Esc cancelar` na edição inline de gesto); fora do modo teclado, exibe o último evento de `manager.lastLog` (em vermelho `accentRed`).

---

## 5. Navegação por Teclado Estilo Binaural Pro (`KeyboardNavigation.swift`)

Sistema completo de navegação espacial via `NSEvent.addLocalMonitorForEvents` (sem conflito com atalhos `⌘/⌃/⌥` do macOS/Thor e sem beep nativo):

### 5.1 Controles Principais
| Tecla | Comportamento |
| :--- | :--- |
| **`↑ ↓ ← →`** | Navegação espacial entre **Sidebar** (`↑ / ↓` já trocam a aba imediatamente; `→` entra no conteúdo em foco), **Header**, **Visão Geral**, **Efeitos Sonoros**, **Gestos (4×2)**, **Configurações** e **Backgrounds** (grade adaptativa 2D via `NavFramesPreferenceKey` com fallback por colunas reais para itens off-screen no `LazyVGrid`). |
| **`← / →` em sliders** | Ajusta **Blur** (`0–25 px`), **Escurecimento** (`0–90%`) e **Rotação** (`5–200s`). Com **`Shift`**, passo `5×`. |
| **`Tab`** | Alterna imediatamente o foco entre a **Sidebar** e a área de detalhes ativa. |
| **`Enter`** | Ativação contextual: troca aba (ou entra no conteúdo se já estiver nela), `Conectar/Desconectar`, atalhos do `Resumo Rápido`, aplica EQ, entra/confirma **edição inline de gesto** (envia 1 único pacote RCSP ao salvar), alterna toggles, aplica background ou salta da busca para o 1º card filtrado. |
| **`Esc`** | Hierarquia segura (nunca fecha o app): (1) cancela edição inline de gesto sem gravar no fone; (2) na busca de Backgrounds, 1º `Esc` limpa texto e 2º `Esc` move foco para a grade; (3) limpa busca ativa; (4) retorna foco para a aba ativa na Sidebar; (5) volta para `Visão Geral` e, por fim, limpa o anel de foco. |

### 5.2 Destaque Visual (`.keyboardFocusRing`)
- Espelha o `.kbd-focus` do **Binaural Pro**: borda branca `2 pt` + glow externo `accentRed` quando navegado por teclado (`2.2 pt` vermelho intenso em modo edição de gesto).
- Clicar com o mouse (`leftMouseDown`) desativa o anel imediatamente e cancela edição inline pendente.
