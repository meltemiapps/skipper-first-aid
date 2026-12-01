import SwiftUI

/// Learn tab: a sidebar of modules (as sections) and their lessons, with the selected lesson
/// as the detail. On iPad both columns stay visible; on iPhone the split view collapses into
/// a normal navigation stack.
struct LearnView: View {
    @Environment(ContentStore.self) private var store
    @Environment(ProgressStore.self) private var progress
    /// `-startLesson <id>` launch argument preselects a lesson (used for App Store screenshots).
    @State private var lessonID: String? = UserDefaults.standard.string(forKey: "startLesson")
    @State private var visibility: NavigationSplitViewVisibility = .all

    private var selection: (Module, Lesson)? {
        guard let lessonID else { return nil }
        for module in store.modules {
            if let lesson = module.lessons.first(where: { $0.id == lessonID }) { return (module, lesson) }
        }
        return nil
    }

    var body: some View {
        NavigationSplitView(columnVisibility: $visibility) {
            List(selection: $lessonID) {
                if store.isFallback {
                    FallbackNotice().listRowBackground(Color.clear)
                }
                ForEach(store.modules) { module in
                    Section {
                        ForEach(module.lessons) { lesson in
                            Label {
                                Text(lesson.title).font(.subheadline.weight(.semibold))
                            } icon: {
                                Image(systemName: progress.isComplete(lesson) ? "checkmark.circle.fill" : "circle")
                                    .foregroundStyle(progress.isComplete(lesson) ? Theme.success : Theme.secondaryText)
                            }
                            .accessibilityIdentifier("learn.lesson.\(lesson.id)")
                            .tag(Optional(lesson.id))
                            .listRowBackground(rowBackground(selected: lessonID == lesson.id))
                        }
                    } header: {
                        HStack(spacing: 10) {
                            IconTile(systemImage: module.symbol, size: 28)
                            Text(module.title)
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(.white)
                                .textCase(nil)
                            Spacer(minLength: 4)
                            StatusPill(state: progress.state(of: module))
                        }
                        .padding(.vertical, 4)
                        .accessibilityIdentifier("learn.module.\(module.id)")
                    }
                }
            }
            .glowBackground()
            .navigationTitle("learn.title")
            .navigationSplitViewColumnWidth(min: 300, ideal: 360, max: 420)
        } detail: {
            NavigationStack {
                if let selection {
                    LessonView(module: selection.0, lesson: selection.1)
                        .id(selection.1.id)
                } else {
                    Placeholder()
                }
            }
        }
        .navigationSplitViewStyle(.balanced)
    }

    private func rowBackground(selected: Bool) -> some View {
        RoundedRectangle(cornerRadius: 14, style: .continuous)
            .fill(selected ? Theme.orange.opacity(0.28) : Color.white.opacity(0.07))
            .padding(.vertical, 2)
    }
}

private struct Placeholder: View {
    var body: some View {
        ContentUnavailableView("learn.selectLesson", systemImage: "book")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .glowBackground()
    }
}

/// List of lessons in one module, used when navigating from Home.
struct ModuleDetailView: View {
    @Environment(ContentStore.self) private var store
    @Environment(ProgressStore.self) private var progress
    @Environment(SettingsStore.self) private var settings
    let module: Module

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(settings.units.render(module.summary))
                    .foregroundStyle(Theme.secondaryText)
                VStack(spacing: 0) {
                    ForEach(Array(module.lessons.enumerated()), id: \.element.id) { index, lesson in
                        NavigationLink {
                            LessonView(module: module, lesson: lesson)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: progress.isComplete(lesson) ? "checkmark.circle.fill" : "circle")
                                    .foregroundStyle(progress.isComplete(lesson) ? Theme.success : Theme.secondaryText)
                                    .font(.title3)
                                Text(lesson.title)
                                    .font(.subheadline.weight(.semibold))
                                    .multilineTextAlignment(.leading)
                                Spacer()
                                Image(systemName: "chevron.forward").font(.footnote).foregroundStyle(Theme.secondaryText)
                            }
                            .padding(16)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        if index < module.lessons.count - 1 { Divider().overlay(Theme.hairline).padding(.leading, 52) }
                    }
                }
                .glassCard(cornerRadius: 24)

                if !store.questions(for: module.id).isEmpty {
                    NavigationLink {
                        QuizView(pool: store.questions(for: module.id))
                    } label: {
                        PrimaryButtonLabel(text: "lesson.testYourself")
                    }
                    .buttonStyle(.plain)
                }
            }
            .foregroundStyle(.white)
            .padding(16)
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
        .glowBackground()
        .navigationTitle(module.title)
    }
}

struct LessonView: View {
    @Environment(ContentStore.self) private var store
    @Environment(ProgressStore.self) private var progress
    @Environment(SettingsStore.self) private var settings
    @Environment(\.horizontalSizeClass) private var sizeClass
    let module: Module
    let lesson: Lesson
    /// Width available to the lesson; two columns only when there is room for both.
    @State private var contentWidth: CGFloat = 0
    /// Illustration shown full screen.
    @State private var zoomed: IllustrationName?

    private var position: Int { (module.lessons.firstIndex(of: lesson) ?? 0) + 1 }

    var body: some View {
        let units = settings.units
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if store.isFallback { FallbackNotice() }

                VStack(alignment: .leading, spacing: 4) {
                    Text(module.title).font(.footnote.weight(.bold)).foregroundStyle(Theme.orangeLight)
                    Text(lesson.title)
                        .font(.system(size: sizeClass == .regular ? 40 : 30, weight: .heavy))
                    Text("lesson.position \(position) \(module.lessons.count)")
                        .font(.footnote).foregroundStyle(Theme.secondaryText)
                }

                if let intro = lesson.intro {
                    Text(units.render(intro)).font(sizeClass == .regular ? .title3 : .body)
                }

                ForEach(lesson.images ?? [], id: \.self) { name in
                    Button {
                        zoomed = IllustrationName(id: name)
                    } label: {
                        Image(name)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                            .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .strokeBorder(Color.white.opacity(0.18), lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Text(verbatim: "\(lesson.title), ") + Text("lesson.illustration"))
                    .accessibilityHint(Text("lesson.illustrationHint"))
                    .accessibilityIdentifier("lesson.illustration.\(name)")
                }

                if sizeClass == .regular && contentWidth >= 760 {
                    HStack(alignment: .top, spacing: 18) {
                        VStack(alignment: .leading, spacing: 14) {
                            facts(units)
                            callout(units)
                        }
                        .frame(width: 340)
                        steps(units)
                    }
                } else {
                    facts(units)
                    steps(units)
                    callout(units)
                }

                HStack(spacing: 10) {
                    Button {
                        progress.setComplete(lesson, !progress.isComplete(lesson))
                    } label: {
                        SecondaryButtonLabel(
                            text: progress.isComplete(lesson) ? LocalizedStringKey("lesson.completed") : LocalizedStringKey("lesson.markComplete"),
                            systemImage: progress.isComplete(lesson) ? "checkmark.circle.fill" : "circle")
                    }
                    if !store.questions(for: module.id).isEmpty {
                        NavigationLink {
                            QuizView(pool: store.questions(for: module.id))
                        } label: {
                            PrimaryButtonLabel(text: "lesson.testYourselfShort")
                        }
                        .accessibilityIdentifier("lesson.quiz")
                    }
                }
                .buttonStyle(.plain)

                Text("lesson.sourceNote").font(.caption).foregroundStyle(Theme.secondaryText)
            }
            .foregroundStyle(.white)
            .padding(16)
            .frame(maxWidth: 1000)
            .background {
                GeometryReader { geo in
                    Color.clear
                        .onAppear { contentWidth = geo.size.width }
                        .onChange(of: geo.size.width) { _, width in contentWidth = width }
                }
            }
            .frame(maxWidth: .infinity)
        }
        .glowBackground()
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(item: $zoomed) { item in
            IllustrationViewer(name: item.id, title: lesson.title)
        }
    }

    @ViewBuilder
    private func facts(_ units: UnitFormatter) -> some View {
        if let facts = lesson.keyFacts, !facts.isEmpty {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: 8)], spacing: 8) {
                ForEach(facts, id: \.self) { fact in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(units.render(fact.value))
                            .font(.title3.weight(.heavy))
                            .minimumScaleFactor(0.7)
                            .lineLimit(1)
                        Text(units.render(fact.label))
                            .font(.caption2)
                            .foregroundStyle(Theme.secondaryText)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, minHeight: 72, alignment: .topLeading)
                    .glassCard(cornerRadius: 20, prominent: true)
                }
            }
        }
    }

    private func steps(_ units: UnitFormatter) -> some View {
        VStack(spacing: 0) {
            ForEach(Array(lesson.steps.enumerated()), id: \.offset) { index, step in
                HStack(alignment: .top, spacing: 12) {
                    Text(index + 1, format: .number)
                        .font(.footnote.weight(.heavy))
                        .frame(width: 28, height: 28)
                        .background(Theme.orange.opacity(0.26), in: Circle())
                        .foregroundStyle(Theme.orangeLight)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(units.render(step.title)).font(.subheadline.weight(.bold))
                        Text(units.render(step.body)).font(.subheadline).foregroundStyle(.white.opacity(0.86))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.vertical, 12)
                if index < lesson.steps.count - 1 { Divider().overlay(Theme.hairline) }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 4)
        .glassCard(cornerRadius: 26)
    }

    @ViewBuilder
    private func callout(_ units: UnitFormatter) -> some View {
        if let callout = lesson.callout {
            VStack(alignment: .leading, spacing: 4) {
                Text(units.render(callout.title)).font(.subheadline.weight(.heavy)).foregroundStyle(Theme.orangeLight)
                Text(units.render(callout.body)).font(.subheadline)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassCard(cornerRadius: 22, tint: Theme.orange)
        }
    }
}

struct IllustrationName: Identifiable {
    let id: String
}

/// A lesson illustration full screen: pinch to zoom, drag to pan when zoomed,
/// double-tap to toggle zoom.
struct IllustrationViewer: View {
    let name: String
    let title: String
    @Environment(\.dismiss) private var dismiss
    @State private var scale: CGFloat = 1
    @GestureState private var pinch: CGFloat = 1
    @State private var offset: CGSize = .zero
    @GestureState private var drag: CGSize = .zero

    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                Image(name)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .padding(16)
                    .scaleEffect(scale * pinch)
                    .offset(x: offset.width + drag.width, y: offset.height + drag.height)
                    .frame(width: geo.size.width, height: geo.size.height)
                    .contentShape(Rectangle())
                    .gesture(
                        MagnifyGesture()
                            .updating($pinch) { value, state, _ in state = value.magnification }
                            .onEnded { value in
                                scale = min(max(scale * value.magnification, 1), 5)
                                if scale == 1 { offset = .zero }
                            }
                            .simultaneously(with: DragGesture()
                                .updating($drag) { value, state, _ in if scale > 1 { state = value.translation } }
                                .onEnded { value in
                                    if scale > 1 {
                                        offset.width += value.translation.width
                                        offset.height += value.translation.height
                                    }
                                })
                    )
                    .onTapGesture(count: 2) {
                        withAnimation(.easeOut(duration: 0.2)) {
                            if scale > 1 { scale = 1; offset = .zero } else { scale = 2.5 }
                        }
                    }
                    .accessibilityLabel(Text(verbatim: "\(title), ") + Text("lesson.illustration"))
                    .accessibilityIdentifier("illustration.full.\(name)")
            }
            .background(Theme.navy.ignoresSafeArea())
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("common.done") { dismiss() }
                        .accessibilityIdentifier("illustration.close")
                }
            }
        }
    }
}

struct FallbackNotice: View {
    var body: some View {
        Label("content.fallbackNotice", systemImage: "globe")
            .font(.footnote)
            .foregroundStyle(.white)
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassCard(cornerRadius: 16, tint: Theme.teal)
    }
}
