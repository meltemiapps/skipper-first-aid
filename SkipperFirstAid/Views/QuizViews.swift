import SwiftUI

struct QuizHomeView: View {
    @Environment(ContentStore.self) private var store
    @State private var topic: String? = nil

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("quiz.chooseTopic").font(.headline)
                VStack(spacing: 0) {
                    TopicRow(title: Text("quiz.allTopics"),
                             count: min(10, store.content.questions.count),
                             selected: topic == nil) { topic = nil }
                    ForEach(store.modules) { module in
                        let count = store.questions(for: module.id).count
                        if count > 0 {
                            Divider().overlay(Theme.hairline).padding(.leading, 16)
                            TopicRow(title: Text(module.title), count: count,
                                     selected: topic == module.id) { topic = module.id }
                        }
                    }
                }
                .glassCard(cornerRadius: 24)

                NavigationLink {
                    QuizView(pool: store.questions(for: topic), limit: topic == nil ? 10 : nil)
                        .id(topic ?? "all")
                } label: {
                    PrimaryButtonLabel(text: "quiz.start")
                }
                .buttonStyle(.plain)
            }
            .foregroundStyle(.white)
            .padding(16)
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
        .glowBackground()
        .navigationTitle("quiz.title")
    }
}

private struct TopicRow: View {
    let title: Text
    let count: Int
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    title.font(.subheadline.weight(.semibold))
                    Text("home.questionsCount \(count)").font(.footnote).foregroundStyle(Theme.secondaryText)
                }
                Spacer()
                Image(systemName: selected ? "largecircle.fill.circle" : "circle")
                    .foregroundStyle(selected ? Theme.orange : Theme.secondaryText)
                    .font(.title3)
            }
            .padding(16)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

struct QuizView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(SettingsStore.self) private var settings
    private let pool: [Question]
    private let limit: Int?
    @State private var session: QuizSession

    init(pool: [Question], limit: Int? = nil) {
        self.pool = pool
        self.limit = limit
        _session = State(initialValue: QuizSession(pool: pool, limit: limit))
    }

    var body: some View {
        Group {
            if session.questions.isEmpty {
                ContentUnavailableView("quiz.title", systemImage: "questionmark.circle")
            } else if let question = session.current {
                questionView(question)
            } else {
                results
            }
        }
        .foregroundStyle(.white)
        .glowBackground()
        .navigationBarTitleDisplayMode(.inline)
    }

    private func questionView(_ q: Question) -> some View {
        let units = settings.units
        return ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("quiz.questionPosition \(session.index + 1) \(session.questions.count)")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(Theme.secondaryText)
                    ProgressBar(value: Double(session.index + 1) / Double(session.questions.count))
                }

                Text(units.render(q.prompt))
                    .font(.title3.weight(.bold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .glassCard(cornerRadius: 28, prominent: true)

                VStack(spacing: 10) {
                    ForEach(Array(q.options.enumerated()), id: \.offset) { i, option in
                        optionButton(i, units.render(option), q)
                    }
                }

                if let picked = session.picked {
                    let right = picked == q.answer
                    VStack(alignment: .leading, spacing: 4) {
                        Text(right ? LocalizedStringKey("quiz.correct") : LocalizedStringKey("quiz.incorrect"))
                            .font(.subheadline.weight(.heavy))
                        Text(units.render(q.explanation))
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.88))
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .glassCard(cornerRadius: 22, tint: right ? Theme.success : Theme.danger)

                    Button {
                        session.advance()
                    } label: {
                        PrimaryButtonLabel(text: session.isLastQuestion
                                           ? LocalizedStringKey("quiz.finish") : LocalizedStringKey("quiz.next"))
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("quiz.next")
                } else {
                    Text("quiz.tapToCheck")
                        .font(.footnote)
                        .foregroundStyle(Theme.secondaryText)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(16)
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
    }

    private func optionButton(_ i: Int, _ text: String, _ q: Question) -> some View {
        let letter = String(UnicodeScalar(UInt8(65 + i)))
        var tint: Color? = nil
        var chip = Color.white.opacity(0.18)
        var chipText = Color.white
        let picked = session.picked
        if let picked {
            if i == q.answer {
                tint = Theme.success; chip = Theme.success; chipText = Color(hex: 0x052E16)
            } else if i == picked {
                tint = Theme.danger; chip = Theme.danger; chipText = Color(hex: 0x4C0519)
            }
        }
        return Button {
            session.pick(i)
        } label: {
            HStack(spacing: 12) {
                Text(verbatim: letter)
                    .font(.footnote.weight(.heavy))
                    .frame(width: 30, height: 30)
                    .background(chip, in: Circle())
                    .foregroundStyle(chipText)
                Text(text)
                    .font(.subheadline.weight(.semibold))
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 0)
            }
            .padding(12)
            .frame(minHeight: 58)
            .glassCard(cornerRadius: 22, tint: tint)
        }
        .buttonStyle(.plain)
        .disabled(picked != nil && i != q.answer && i != picked)
        .accessibilityIdentifier("quiz.option.\(i)")
    }

    private var results: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "checkmark.seal.fill").font(.system(size: 56)).foregroundStyle(Theme.orange)
            Text("quiz.result \(session.score) \(session.questions.count)")
                .font(.title.weight(.heavy))
                .multilineTextAlignment(.center)
            Spacer()
            Button {
                session = QuizSession(pool: pool, limit: limit)
            } label: {
                PrimaryButtonLabel(text: "quiz.again")
            }
            .buttonStyle(.plain)
            Button("quiz.close") { dismiss() }
                .font(.headline)
                .frame(minHeight: 44)
        }
        .padding(20)
        .frame(maxWidth: 560)
    }
}
