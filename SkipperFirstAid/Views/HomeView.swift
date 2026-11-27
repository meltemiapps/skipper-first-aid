import SwiftUI

struct HomeView: View {
    @Environment(ContentStore.self) private var store
    @Environment(ProgressStore.self) private var progress

    private let columns = [GridItem(.adaptive(minimum: 160), spacing: 12)]

    var body: some View {
        let modules = store.modules
        let done = progress.completedLessons(in: modules)
        let fraction = store.totalLessons == 0 ? 0 : Double(done) / Double(store.totalLessons)

        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("badge.unofficial")
                            .font(.caption.weight(.semibold))
                            .tracking(0.8)
                            .foregroundStyle(Theme.secondaryText)
                            .accessibilityIdentifier("home.unofficial")
                        Text(verbatim: "Skipper First Aid")
                            .font(.system(size: 34, weight: .heavy))
                    }
                    Spacer()
                    NavigationLink {
                        SettingsView()
                    } label: {
                        Image(systemName: "globe")
                            .font(.title3)
                            .frame(width: 44, height: 44)
                            .glassCard(cornerRadius: 22)
                    }
                    .accessibilityLabel(Text("settings.title"))
                    .accessibilityIdentifier("home.settings")
                }

                HStack(spacing: 16) {
                    ProgressRing(value: fraction)
                    VStack(alignment: .leading, spacing: 8) {
                        Text("home.progress").font(.headline)
                        Text("home.progressDetail \(done) \(store.totalLessons)")
                            .font(.footnote)
                            .foregroundStyle(Theme.secondaryText)
                        NavigationLink {
                            QuizView(pool: store.questions(for: nil), limit: 10)
                        } label: {
                            Text("home.practiceQuiz")
                                .font(.subheadline.weight(.heavy))
                                .padding(.horizontal, 4)
                        }
                        .primaryGlassButton()
                    }
                    Spacer(minLength: 0)
                }
                .padding(18)
                .glassCard(cornerRadius: 28)

                if let next = progress.nextLesson(in: modules) {
                    let lesson = next.1
                    NavigationLink {
                        LessonView(module: next.0, lesson: lesson)
                    } label: {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("home.continue")
                                .font(.caption.weight(.heavy))
                                .tracking(0.8)
                                .foregroundStyle(Theme.orangeLight)
                            Text(lesson.title)
                                .font(.title3.weight(.bold))
                                .multilineTextAlignment(.leading)
                            Text(next.0.title)
                                .font(.subheadline)
                                .foregroundStyle(Theme.secondaryText)
                            ProgressBar(value: Double(progress.completedLessons(in: [next.0])) / Double(max(1, next.0.lessons.count)))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .glassCard(cornerRadius: 28, prominent: true)
                    }
                    .accessibilityIdentifier("home.continueLesson")
                } else {
                    Label("home.allDone", systemImage: "checkmark.seal")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .glassCard(cornerRadius: 28, prominent: true)
                }

                NavigationLink {
                    QuickRefView()
                } label: {
                    HStack(spacing: 12) {
                        IconTile(systemImage: "antenna.radiowaves.left.and.right", size: 40)
                        VStack(alignment: .leading, spacing: 2) {
                            Text("home.emergencyTitle").font(.subheadline.weight(.bold))
                            Text("home.emergencySubtitle").font(.footnote).foregroundStyle(Theme.secondaryText)
                        }
                        Spacer()
                        Image(systemName: "chevron.forward").font(.footnote).foregroundStyle(Theme.secondaryText)
                    }
                    .padding(14)
                    .glassCard(cornerRadius: 22, tint: Theme.orange)
                }
                .accessibilityIdentifier("home.quickRef")

                Text("home.modules")
                    .font(.title2.weight(.bold))
                    .padding(.top, 6)

                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(modules) { module in
                        NavigationLink {
                            ModuleDetailView(module: module)
                        } label: {
                            ModuleTile(module: module)
                        }
                    }
                }
            }
            .buttonStyle(.plain)
            .foregroundStyle(.white)
            .padding(16)
            .frame(maxWidth: 900)
            .frame(maxWidth: .infinity)
        }
        .glowBackground()
        .toolbar(.hidden, for: .navigationBar)
    }
}

struct ModuleTile: View {
    @Environment(ProgressStore.self) private var progress
    let module: Module

    var body: some View {
        let done = progress.completedLessons(in: [module])
        VStack(alignment: .leading, spacing: 10) {
            IconTile(systemImage: module.symbol)
            Text(module.title)
                .font(.subheadline.weight(.semibold))
                .multilineTextAlignment(.leading)
                .lineLimit(2, reservesSpace: true)
            HStack(spacing: 8) {
                ProgressBar(value: Double(done) / Double(max(1, module.lessons.count)))
                Text(verbatim: "\(done)/\(module.lessons.count)")
                    .font(.caption)
                    .foregroundStyle(Theme.secondaryText)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, minHeight: 120, alignment: .topLeading)
        .glassCard(cornerRadius: 24)
    }
}

struct StatusPill: View {
    let state: ModuleState

    var body: some View {
        switch state {
        case .done: Pill(text: "status.done", background: Theme.success.opacity(0.85), foreground: Color(hex: 0x052E16))
        case .inProgress: Pill(text: "status.inProgress")
        case .notStarted: Pill(text: "status.start", background: Color.white.opacity(0.16), foreground: .white)
        }
    }
}
