import SwiftUI

/// Visual language: dark navy with soft colour glows and translucent glass cards.
/// On iOS 26 and later cards use Apple's Liquid Glass (`glassEffect`); earlier systems
/// fall back to a frosted material that looks close to it.
/// No cross or crescent emblems are used anywhere: protected emblems are off limits,
/// and the app avoids any first aid organisation's branding.
enum Theme {
    static let navy = Color(hex: 0x0B1F2E)
    static let ink = Color(hex: 0x0F2433)
    static let orange = Color(hex: 0xF26B1D)
    static let orangeLight = Color(hex: 0xFFB98A)
    static let teal = Color(hex: 0x24D6BE)
    static let blue = Color(hex: 0x40A0FF)
    static let breath = Color(hex: 0x5EEAD4)
    static let success = Color(hex: 0x4ADE80)
    static let danger = Color(hex: 0xFB7185)
    static let secondaryText = Color.white.opacity(0.78)
    static let hairline = Color.white.opacity(0.14)
}

extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}

// MARK: - Background

/// Navy background with three soft glows, shared by every screen.
struct GlowBackground: View {
    var body: some View {
        GeometryReader { geo in
            let s = max(geo.size.width, geo.size.height) * 0.7
            ZStack {
                Theme.navy
                glow(Theme.orange, 0.42).frame(width: s, height: s)
                    .position(x: geo.size.width * 0.95, y: geo.size.height * 0.05)
                glow(Theme.teal, 0.30).frame(width: s, height: s)
                    .position(x: 0, y: geo.size.height * 0.62)
                glow(Theme.blue, 0.24).frame(width: s * 0.8, height: s * 0.8)
                    .position(x: geo.size.width, y: geo.size.height)
            }
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }

    private func glow(_ color: Color, _ opacity: Double) -> some View {
        RadialGradient(colors: [color.opacity(opacity), color.opacity(0)], center: .center, startRadius: 0, endRadius: 400)
            .clipShape(Circle())
    }
}

extension View {
    /// Places the shared glow background behind a screen.
    func glowBackground() -> some View {
        background(GlowBackground())
            .scrollContentBackground(.hidden)
    }

    /// Liquid Glass card on iOS 26+, frosted material before that.
    func glassCard(cornerRadius: CGFloat = 24, tint: Color? = nil, prominent: Bool = false) -> some View {
        modifier(GlassCard(cornerRadius: cornerRadius, tint: tint, prominent: prominent))
    }
}

struct GlassCard: ViewModifier {
    var cornerRadius: CGFloat
    var tint: Color?
    var prominent: Bool

    @ViewBuilder
    func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            content.glassEffect(glass, in: shape)
        } else {
            fallback(content, shape)
        }
        #else
        fallback(content, shape)
        #endif
    }

    #if compiler(>=6.2)
    @available(iOS 26.0, *)
    private var glass: Glass {
        if let tint { return Glass.regular.tint(tint.opacity(0.35)) }
        return .regular
    }
    #endif

    private func fallback(_ content: Content, _ shape: RoundedRectangle) -> some View {
        content
            .background {
                shape.fill(prominent ? .regularMaterial : .ultraThinMaterial)
                if let tint { shape.fill(tint.opacity(0.18)) }
            }
            .overlay(shape.strokeBorder(Color.white.opacity(prominent ? 0.30 : 0.20), lineWidth: 1))
            .shadow(color: .black.opacity(0.28), radius: 18, y: 10)
    }
}

// MARK: - Shared pieces

struct Pill: View {
    let text: LocalizedStringKey
    var background: Color = Theme.orange
    var foreground: Color = Theme.ink

    var body: some View {
        Text(text)
            .font(.caption.weight(.heavy))
            .tracking(0.6)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(background, in: Capsule())
            .foregroundStyle(foreground)
    }
}

/// Orange capsule button label used for primary actions.
struct PrimaryButtonLabel: View {
    let text: LocalizedStringKey

    var body: some View {
        Text(text)
            .font(.headline.weight(.heavy))
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(Theme.orange, in: Capsule())
            .foregroundStyle(Theme.ink)
            .shadow(color: Theme.orange.opacity(0.35), radius: 14, y: 8)
    }
}

/// Glass capsule button label used for secondary actions.
struct SecondaryButtonLabel: View {
    let text: LocalizedStringKey
    var systemImage: String? = nil

    var body: some View {
        Group {
            if let systemImage { Label(text, systemImage: systemImage) } else { Text(text) }
        }
        .font(.headline)
        .frame(maxWidth: .infinity, minHeight: 52)
        .foregroundStyle(.white)
        .glassCard(cornerRadius: 26, prominent: true)
    }
}

struct IconTile: View {
    let systemImage: String
    var size: CGFloat = 36

    var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: size * 0.5, weight: .semibold))
            .frame(width: size, height: size)
            .background(Theme.orange.opacity(0.24), in: RoundedRectangle(cornerRadius: size / 3, style: .continuous))
            .foregroundStyle(Theme.orangeLight)
    }
}

/// Lifebuoy with a pulse line. Original artwork for this app.
struct AppMark: View {
    var size: CGFloat = 72

    var body: some View {
        ZStack {
            Circle()
                .stroke(Theme.orange, style: StrokeStyle(lineWidth: size * 0.125, dash: [size * 0.37, size * 0.153]))
                .rotationEffect(.degrees(-20))
                .frame(width: size * 0.667, height: size * 0.667)
            PulseShape()
                .stroke(.white, style: StrokeStyle(lineWidth: size * 0.038, lineCap: .round, lineJoin: .round))
                .frame(width: size * 0.36, height: size * 0.2)
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}

private struct PulseShape: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path()
        let pts: [(CGFloat, CGFloat)] = [(0, 0.5), (0.23, 0.5), (0.35, 0), (0.54, 1), (0.69, 0.21), (0.81, 0.5), (1, 0.5)]
        for (i, pt) in pts.enumerated() {
            let point = CGPoint(x: r.minX + pt.0 * r.width, y: r.minY + pt.1 * r.height)
            if i == 0 { p.move(to: point) } else { p.addLine(to: point) }
        }
        return p
    }
}

struct ProgressBar: View {
    let value: Double
    var fill: Color = Theme.orange

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.white.opacity(0.16))
                Capsule().fill(fill).frame(width: max(0, min(1, value)) * geo.size.width)
            }
        }
        .frame(height: 6)
        .accessibilityElement()
        .accessibilityValue(Text(value, format: .percent.precision(.fractionLength(0))))
    }
}

struct ProgressRing: View {
    let value: Double

    var body: some View {
        ZStack {
            Circle().stroke(Color.white.opacity(0.16), lineWidth: 9)
            Circle()
                .trim(from: 0, to: max(0, min(1, value)))
                .stroke(Theme.orange, style: StrokeStyle(lineWidth: 9, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text(value, format: .percent.precision(.fractionLength(0)))
                .font(.headline.weight(.bold))
        }
        .frame(width: 80, height: 80)
    }
}

// MARK: - Native Liquid Glass helpers

/// Groups glass shapes so iOS 26 can blend and morph them together.
/// Earlier systems just show the content.
struct GlassGroup<Content: View>: View {
    var spacing: CGFloat = 16
    @ViewBuilder var content: Content

    var body: some View {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            GlassEffectContainer(spacing: spacing) { content }
        } else {
            content
        }
        #else
        content
        #endif
    }
}

extension View {
    /// Orange prominent glass button on iOS 26+, an orange capsule button before that.
    /// Use with a plain label (no background of its own).
    @ViewBuilder
    func primaryGlassButton() -> some View {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            self.buttonStyle(.glassProminent).tint(Theme.orange).foregroundStyle(Theme.ink)
        } else {
            self.buttonStyle(.borderedProminent).buttonBorderShape(.capsule).tint(Theme.orange).foregroundStyle(Theme.ink)
        }
        #else
        self.buttonStyle(.borderedProminent).buttonBorderShape(.capsule).tint(Theme.orange).foregroundStyle(Theme.ink)
        #endif
    }

    /// Clear glass button on iOS 26+, a frosted capsule before that.
    @ViewBuilder
    func secondaryGlassButton() -> some View {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            self.buttonStyle(.glass).foregroundStyle(.white)
        } else {
            self.buttonStyle(.bordered).buttonBorderShape(.capsule).tint(.white).foregroundStyle(.white)
        }
        #else
        self.buttonStyle(.bordered).buttonBorderShape(.capsule).tint(.white).foregroundStyle(.white)
        #endif
    }
}
