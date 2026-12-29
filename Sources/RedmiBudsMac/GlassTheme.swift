import SwiftUI

enum BinauralPalette {
    static let bgBase = Color(red: 0x08 / 255.0, green: 0x03 / 255.0, blue: 0x03 / 255.0)
    static let accentRed = Color(red: 1.0, green: 0x1E / 255.0, blue: 0x27 / 255.0)
    static let accentRedGlow = Color(red: 1.0, green: 0x1E / 255.0, blue: 0x27 / 255.0).opacity(0.55)
    static let accentGreen = Color(red: 0x30 / 255.0, green: 0xD1 / 255.0, blue: 0x58 / 255.0)
    static let accentOrange = Color(red: 1.0, green: 0x95 / 255.0, blue: 0.0)
    static let glassTint = Color(red: 20 / 255.0, green: 6 / 255.0, blue: 10 / 255.0).opacity(0.38)
    static let glassBorder = Color.white.opacity(0.14)
    static let glassHighlight = Color.white.opacity(0.22)
}

struct LiquidGlassCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 16
    var isSelected: Bool = false
    var useMaterial: Bool = false

    func body(content: Content) -> some View {
        content
            .background {
                if useMaterial {
                    ZStack {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .fill(.ultraThinMaterial)
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .fill(isSelected ? BinauralPalette.accentRed.opacity(0.18) : BinauralPalette.glassTint)
                    }
                } else {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    isSelected
                                        ? BinauralPalette.accentRed.opacity(0.24)
                                        : Color(red: 28 / 255.0, green: 12 / 255.0, blue: 16 / 255.0).opacity(0.62),
                                    isSelected
                                        ? BinauralPalette.accentRed.opacity(0.12)
                                        : Color(red: 14 / 255.0, green: 6 / 255.0, blue: 9 / 255.0).opacity(0.56)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
            }
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(
                        LinearGradient(
                            colors: [
                                isSelected ? BinauralPalette.accentRed.opacity(0.85) : BinauralPalette.glassHighlight,
                                BinauralPalette.glassBorder.opacity(0.45),
                                Color.white.opacity(0.05)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: isSelected ? 1.4 : 1.0
                    )
            }
            .shadow(
                color: useMaterial
                    ? (isSelected ? BinauralPalette.accentRedGlow.opacity(0.35) : Color.black.opacity(0.32))
                    : (isSelected ? BinauralPalette.accentRedGlow.opacity(0.25) : Color.clear),
                radius: useMaterial ? 14 : 8,
                x: 0,
                y: useMaterial ? 8 : 3
            )
    }
}

struct KeyboardFocusRingModifier: ViewModifier {
    var isFocused: Bool
    var isEditing: Bool = false
    var cornerRadius: CGFloat = 12

    func body(content: Content) -> some View {
        content
            .overlay {
                if isFocused || isEditing {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(
                            isEditing ? BinauralPalette.accentRed : Color.white.opacity(0.88),
                            lineWidth: isEditing ? 2.2 : 2.0
                        )
                        .padding(-2)
                }
            }
            .shadow(
                color: (isFocused || isEditing)
                    ? BinauralPalette.accentRed.opacity(isEditing ? 0.55 : 0.30)
                    : .clear,
                radius: isEditing ? 12 : 8,
                x: 0,
                y: 0
            )
            .shadow(
                color: (isFocused || isEditing) ? Color.black.opacity(0.35) : .clear,
                radius: 6,
                x: 0,
                y: 3
            )
            .animation(.easeOut(duration: 0.12), value: isFocused)
            .animation(.easeOut(duration: 0.12), value: isEditing)
    }
}

extension View {
    func liquidGlassPanel(cornerRadius: CGFloat = 16, isSelected: Bool = false) -> some View {
        modifier(LiquidGlassCardModifier(cornerRadius: cornerRadius, isSelected: isSelected, useMaterial: true))
    }

    func liquidGlassCard(cornerRadius: CGFloat = 16, isSelected: Bool = false) -> some View {
        modifier(LiquidGlassCardModifier(cornerRadius: cornerRadius, isSelected: isSelected, useMaterial: false))
    }

    func keyboardFocusRing(isFocused: Bool, isEditing: Bool = false, cornerRadius: CGFloat = 12) -> some View {
        modifier(KeyboardFocusRingModifier(isFocused: isFocused, isEditing: isEditing, cornerRadius: cornerRadius))
    }

    func navFrame(_ id: String) -> some View {
        background(
            GeometryReader { geo in
                Color.clear.preference(
                    key: NavFramesPreferenceKey.self,
                    value: [id: geo.frame(in: .named("navSpace"))]
                )
            }
        )
    }
}
