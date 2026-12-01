import SwiftUI
import Combine

struct QuickRefView: View {
    @Environment(ContentStore.self) private var store
    @Environment(SettingsStore.self) private var settings

    private let columns = [GridItem(.adaptive(minimum: 300), spacing: 14, alignment: .top)]

    var body: some View {
        let units = settings.units
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top, spacing: 14) {
                    Image(systemName: "antenna.radiowaves.left.and.right")
                        .font(.title2.weight(.semibold))
                        .frame(width: 52, height: 52)
                        .background(Theme.orange, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .foregroundStyle(Theme.ink)
                    Text("quickRef.emergency").font(.subheadline.weight(.semibold))
                        .accessibilityIdentifier("quickRef.emergency")
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .glassCard(cornerRadius: 26, tint: Theme.orange, prominent: true)

                RhythmTrainer()

                if store.isFallback { FallbackNotice() }

                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(store.content.quickReference) { card in
                        VStack(alignment: .leading, spacing: 10) {
                            HStack(spacing: 10) {
                                IconTile(systemImage: card.symbol)
                                Text(units.render(card.title)).font(.headline)
                            }
                            .accessibilityElement(children: .combine)
                            .accessibilityIdentifier("quickRef.card.\(card.id)")
                            ForEach(card.points, id: \.self) { point in
                                HStack(alignment: .top, spacing: 8) {
                                    Circle().fill(Theme.orange).frame(width: 6, height: 6).padding(.top, 7)
                                    Text(units.render(point)).font(.subheadline).foregroundStyle(.white.opacity(0.86))
                                }
                            }
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                        .glassCard(cornerRadius: 24)
                    }
                }
                Text("lesson.sourceNote").font(.caption).foregroundStyle(Theme.secondaryText)
            }
            .foregroundStyle(.white)
            .padding(16)
            .frame(maxWidth: 1000)
            .frame(maxWidth: .infinity)
        }
        .glowBackground()
        .navigationTitle("quickRef.title")
    }
}

/// Timing for the CPR rhythm trainer: 110 beats a minute, 30 compressions, then a pause
/// long enough for two rescue breaths of about 1 second each (6 beats, about 3.3 seconds).
enum RhythmPlan {
    static let beatsPerMinute = 110.0
    static let compressions = 30
    static let breathBeats = 6
    static var cycleBeats: Int { compressions + breathBeats }
    static var beatInterval: TimeInterval { 60.0 / beatsPerMinute }
    static var breathPause: TimeInterval { Double(breathBeats) * beatInterval }
    /// Beat that follows `beat` (1-based; wraps after the breath pause).
    static func next(after beat: Int) -> Int { beat >= cycleBeats ? 1 : beat + 1 }
    static func isBreathPause(_ beat: Int) -> Bool { beat > compressions }
}

/// Practice metronome built on `RhythmPlan`. A revision aid only; the copy says so.
struct RhythmTrainer: View {
    @State private var running = false
    @State private var beat = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private let timer = Timer.publish(every: RhythmPlan.beatInterval, on: .main, in: .common).autoconnect()

    private var breaths: Bool { running && RhythmPlan.isBreathPause(beat) }
    private var pulse: Bool { running && !breaths && beat % 2 == 1 }

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 24) { dial; copy }
            VStack(alignment: .leading, spacing: 16) { HStack { Spacer(); dial; Spacer() }; copy }
        }
        .padding(18)
        .glassCard(cornerRadius: 28)
        .onReceive(timer) { _ in
            guard running else { return }
            beat = RhythmPlan.next(after: beat)
        }
    }

    private var dial: some View {
        VStack(spacing: 2) {
            Group {
                if !running { Text(verbatim: "30:2") } else if breaths { Text(verbatim: "2") } else { Text(beat, format: .number) }
            }
            .font(.system(size: 56, weight: .heavy))
            Text(!running ? LocalizedStringKey("trainer.ready") : (breaths ? LocalizedStringKey("trainer.breaths") : LocalizedStringKey("trainer.compressions")))
                .font(.footnote.weight(.bold))
                .foregroundStyle(.white.opacity(0.86))
        }
        .frame(width: 170, height: 170)
        .background(breaths ? Theme.breath.opacity(0.30) : Color.white.opacity(0.12), in: Circle())
        .overlay(Circle().strokeBorder(Color.white.opacity(0.28), lineWidth: 2))
        .shadow(color: Theme.orange.opacity(pulse ? 0.6 : 0.2), radius: pulse ? 26 : 10)
        .scaleEffect(pulse && !reduceMotion ? 0.94 : 1)
        .animation(.easeOut(duration: 0.12), value: beat)
        .accessibilityElement(children: .combine)
    }

    private var copy: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("trainer.title").font(.title3.weight(.heavy))
            Text("trainer.body").font(.subheadline).foregroundStyle(.white.opacity(0.86))
            Text("trainer.note").font(.footnote.weight(.semibold)).foregroundStyle(Theme.orangeLight)
                .accessibilityIdentifier("trainer.note")
            Button {
                running.toggle()
                beat = running ? 1 : 0
            } label: {
                Text(running ? LocalizedStringKey("trainer.stop") : LocalizedStringKey("trainer.start"))
                    .font(.headline.weight(.heavy))
                    .padding(.horizontal, 10)
                    .frame(minHeight: 34)
            }
            .primaryGlassButton()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// The disclaimer text, shared by the About screen and the welcome sheet.
struct DisclaimerSections: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 10) {
                Pill(text: "about.independent")
                    .accessibilityIdentifier("about.unofficial")
                Text("about.independentBody").font(.subheadline)
            }
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassCard(cornerRadius: 26, tint: Theme.orange, prominent: true)

            section("about.notSubstitute.title", "about.notSubstitute.body")
            section("about.privacy.title", "about.privacy.body")
            section("about.trademarks.title", "about.trademarks.body")
        }
        .foregroundStyle(.white)
    }

    private func section(_ title: LocalizedStringKey, _ body: LocalizedStringKey) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.headline)
            Text(body).font(.subheadline).foregroundStyle(.white.opacity(0.86))
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassCard(cornerRadius: 24)
    }
}

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                DisclaimerSections()
                VStack(spacing: 0) {
                    Link(destination: AppConfig.privacyPolicyURL) {
                        LinkRow(title: "about.fullPolicy", systemImage: "hand.raised")
                    }
                    Divider().overlay(Theme.hairline)
                    Link(destination: AppConfig.supportMailURL) {
                        LinkRow(title: "about.contact", systemImage: "envelope")
                    }
                    Divider().overlay(Theme.hairline)
                    HStack {
                        Text("about.version")
                        Spacer()
                        Text(verbatim: AppConfig.versionString)
                    }
                    .font(.subheadline)
                    .foregroundStyle(Theme.secondaryText)
                    .padding(16)
                }
                .glassCard(cornerRadius: 24)
            }
            .padding(16)
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
        .glowBackground()
        .navigationTitle("about.title")
    }
}

struct LinkRow: View {
    let title: LocalizedStringKey
    let systemImage: String
    var trailing: LocalizedStringKey? = nil

    var body: some View {
        HStack {
            Label(title, systemImage: systemImage)
            Spacer()
            if let trailing { Text(trailing).foregroundStyle(Theme.secondaryText) }
            Image(systemName: "chevron.forward").font(.footnote).foregroundStyle(Theme.secondaryText)
        }
        .font(.subheadline.weight(.semibold))
        .foregroundStyle(.white)
        .padding(16)
        .contentShape(Rectangle())
    }
}

struct SettingsView: View {
    @Environment(SettingsStore.self) private var settings
    @Environment(ProgressStore.self) private var progress
    @Environment(\.openURL) private var openURL
    @State private var confirmingReset = false

    private var currentLanguage: String {
        let code = Bundle.main.preferredLocalizations.first ?? "en"
        return Locale(identifier: code).localizedString(forIdentifier: code)?.localizedCapitalized ?? code
    }

    var body: some View {
        @Bindable var settings = settings
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("settings.language").font(.headline)
                        Spacer()
                        Text(verbatim: currentLanguage).font(.subheadline.weight(.semibold)).foregroundStyle(Theme.orangeLight)
                    }
                    Text("settings.languageHint").font(.footnote).foregroundStyle(Theme.secondaryText)
                    Button {
                        if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
                    } label: {
                        SecondaryButtonLabel(text: "settings.openSettings", systemImage: "globe")
                    }
                    .buttonStyle(.plain)
                }
                .padding(16)
                .glassCard(cornerRadius: 26)

                VStack(alignment: .leading, spacing: 12) {
                    Text("settings.units").font(.headline)
                    Text("settings.temperature").font(.subheadline.weight(.semibold))
                    Picker("settings.temperature", selection: $settings.temperature) {
                        ForEach(TemperaturePreference.allCases) { Text($0.label).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    Text("settings.length").font(.subheadline.weight(.semibold))
                    Picker("settings.length", selection: $settings.length) {
                        ForEach(LengthPreference.allCases) { Text($0.label).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    Text(settings.units.render("{cm:5-6} · {temp:35} · {temp:40}"))
                        .font(.subheadline.weight(.semibold))
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .glassCard(cornerRadius: 16, prominent: true)
                    Text("settings.unitsHint").font(.footnote).foregroundStyle(Theme.secondaryText)
                }
                .padding(16)
                .glassCard(cornerRadius: 26)

                VStack(spacing: 0) {
                    NavigationLink {
                        AboutView()
                    } label: {
                        LinkRow(title: "settings.about", systemImage: "info.circle")
                    }
                    .accessibilityIdentifier("settings.about")
                    Divider().overlay(Theme.hairline)
                    Link(destination: AppConfig.sourceCodeURL) {
                        LinkRow(title: "settings.sourceCode", systemImage: "chevron.left.forwardslash.chevron.right", trailing: "settings.mitLicence")
                    }
                    Divider().overlay(Theme.hairline)
                    Button(role: .destructive) {
                        confirmingReset = true
                    } label: {
                        Label("settings.resetProgress", systemImage: "arrow.counterclockwise")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Theme.danger)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(16)
                    }
                }
                .buttonStyle(.plain)
                .glassCard(cornerRadius: 24)
            }
            .foregroundStyle(.white)
            .padding(16)
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
        .glowBackground()
        .navigationTitle("settings.title")
        .confirmationDialog("settings.resetProgress", isPresented: $confirmingReset, titleVisibility: .visible) {
            Button("settings.resetProgress", role: .destructive) { progress.reset() }
            Button("common.cancel", role: .cancel) {}
        } message: {
            Text("settings.resetConfirm")
        }
    }
}
