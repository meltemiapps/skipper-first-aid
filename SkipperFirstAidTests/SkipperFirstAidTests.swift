import XCTest
import UIKit
@testable import SkipperFirstAid

final class UnitFormatterTests: XCTestCase {
    private let uk = Locale(identifier: "en_GB")
    private let us = Locale(identifier: "en_US")

    private func formatter(_ t: TemperaturePreference, _ l: LengthPreference, _ locale: Locale? = nil) -> UnitFormatter {
        UnitFormatter(temperature: t, length: l, locale: locale ?? uk)
    }

    func testCelsiusAndFahrenheit() {
        XCTAssertEqual(formatter(.celsius, .metric).render("{temp:35}"), "35\u{00A0}°C")
        XCTAssertEqual(formatter(.fahrenheit, .metric).render("{temp:35}"), "95\u{00A0}°F")
        XCTAssertEqual(formatter(.fahrenheit, .metric).render("{temp:0}"), "32\u{00A0}°F")
        XCTAssertEqual(formatter(.fahrenheit, .metric).render("{temp:37.5}"), "100\u{00A0}°F") // 99.5 rounds half to even
    }

    func testTemperatureRange() {
        XCTAssertEqual(formatter(.celsius, .metric).render("{temp:32-35}"), "32–35\u{00A0}°C")
        XCTAssertEqual(formatter(.fahrenheit, .metric).render("{temp:10-15}"), "50–59\u{00A0}°F")
    }

    func testCentimetresAndInches() {
        XCTAssertEqual(formatter(.celsius, .metric).render("{cm:5-6}"), "5–6\u{00A0}cm")
        XCTAssertEqual(formatter(.celsius, .imperial).render("{cm:5-6}"), "2–2.4\u{00A0}in")
        XCTAssertEqual(formatter(.celsius, .imperial).render("{cm:2.54}"), "1\u{00A0}in")
    }

    func testMetresAndFeet() {
        XCTAssertEqual(formatter(.celsius, .metric).render("{m:2}"), "2\u{00A0}m")
        XCTAssertEqual(formatter(.celsius, .imperial).render("{m:2}"), "7\u{00A0}ft")
    }

    func testTokenParsingInSentence() {
        let text = "Press {cm:5-6} deep; cool for 20 minutes below {temp:20}. Keep {m:2} apart."
        XCTAssertEqual(formatter(.celsius, .metric).render(text),
                       "Press 5–6\u{00A0}cm deep; cool for 20 minutes below 20\u{00A0}°C. Keep 2\u{00A0}m apart.")
        XCTAssertEqual(formatter(.fahrenheit, .imperial).render(text),
                       "Press 2–2.4\u{00A0}in deep; cool for 20 minutes below 68\u{00A0}°F. Keep 7\u{00A0}ft apart.")
    }

    func testTextWithoutTokensIsUnchanged() {
        let text = "Call 112 or 999 {not a token} {km:5}"
        XCTAssertEqual(formatter(.fahrenheit, .imperial).render(text), text)
    }

    func testAutomaticFollowsRegion() {
        XCTAssertEqual(formatter(.automatic, .automatic, uk).render("{temp:35} {cm:5}"), "35\u{00A0}°C 5\u{00A0}cm")
        XCTAssertEqual(formatter(.automatic, .automatic, us).render("{temp:35} {cm:5}"), "95\u{00A0}°F 2\u{00A0}in")
    }

    func testLocaleDecimalSeparator() {
        let de = UnitFormatter(temperature: .celsius, length: .imperial, locale: Locale(identifier: "de_DE"))
        XCTAssertEqual(de.render("{cm:6}"), "2,4\u{00A0}in")
    }
}

final class ProgressStoreTests: XCTestCase {
    private var defaults: UserDefaults!
    private var suite: String!

    override func setUp() {
        suite = "ProgressStoreTests.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suite)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suite)
    }

    private func lesson(_ id: String) -> Lesson {
        Lesson(id: id, title: id, intro: nil, keyFacts: nil, steps: [], callout: nil, images: nil)
    }

    private func module(_ id: String, _ lessons: [Lesson]) -> Module {
        Module(id: id, title: id, summary: "", symbol: "book", lessons: lessons)
    }

    func testSaveAndLoad() {
        let a = lesson("a"), b = lesson("b")
        let store = ProgressStore(defaults: defaults)
        XCTAssertFalse(store.isComplete(a))
        store.setComplete(a, true)
        store.setComplete(b, true)
        store.setComplete(b, false)

        let reloaded = ProgressStore(defaults: defaults)
        XCTAssertTrue(reloaded.isComplete(a))
        XCTAssertFalse(reloaded.isComplete(b))
        XCTAssertEqual(reloaded.completed, ["a"])
    }

    func testReset() {
        let store = ProgressStore(defaults: defaults)
        store.setComplete(lesson("a"), true)
        store.reset()
        XCTAssertTrue(store.completed.isEmpty)
        XCTAssertTrue(ProgressStore(defaults: defaults).completed.isEmpty)
    }

    func testModuleStateAndNextLesson() {
        let l1 = lesson("1"), l2 = lesson("2"), l3 = lesson("3")
        let m1 = module("m1", [l1, l2]), m2 = module("m2", [l3])
        let store = ProgressStore(defaults: defaults)
        XCTAssertEqual(store.state(of: m1), .notStarted)
        XCTAssertEqual(store.nextLesson(in: [m1, m2])?.1, l1)

        store.setComplete(l1, true)
        XCTAssertEqual(store.state(of: m1), .inProgress)
        XCTAssertEqual(store.nextLesson(in: [m1, m2])?.1, l2)

        store.setComplete(l2, true)
        XCTAssertEqual(store.state(of: m1), .done)
        XCTAssertEqual(store.completedModules(in: [m1, m2]), 1)
        XCTAssertEqual(store.completedLessons(in: [m1, m2]), 2)
        XCTAssertEqual(store.nextLesson(in: [m1, m2])?.1, l3)

        store.setComplete(l3, true)
        XCTAssertNil(store.nextLesson(in: [m1, m2]))
    }
}

final class QuizSessionTests: XCTestCase {
    private func question(_ id: String, answer: Int) -> Question {
        Question(id: id, module: "m", prompt: id, options: ["A", "B", "C"], answer: answer, explanation: "")
    }

    func testScoringCountsOnlyCorrectFirstAnswers() {
        var quiz = QuizSession(questions: [question("q1", answer: 0), question("q2", answer: 2), question("q3", answer: 1)])
        XCTAssertEqual(quiz.pick(0), true)
        XCTAssertNil(quiz.pick(1), "a second answer to the same question is ignored")
        XCTAssertEqual(quiz.score, 1)
        quiz.advance()

        XCTAssertEqual(quiz.pick(1), false)
        quiz.advance()

        XCTAssertTrue(quiz.isLastQuestion)
        XCTAssertEqual(quiz.pick(1), true)
        XCTAssertFalse(quiz.finished)
        quiz.advance()

        XCTAssertTrue(quiz.finished)
        XCTAssertNil(quiz.current)
        XCTAssertEqual(quiz.score, 2)
        XCTAssertNil(quiz.pick(0), "no answers after the quiz has finished")
    }

    func testCannotAdvanceWithoutAnswering() {
        var quiz = QuizSession(questions: [question("q1", answer: 0), question("q2", answer: 0)])
        quiz.advance()
        XCTAssertEqual(quiz.index, 0)
        XCTAssertFalse(quiz.hasAnswered)
    }

    func testPoolIsLimitedAndShuffled() {
        let pool = (0..<20).map { question("q\($0)", answer: 0) }
        var rng = SeededGenerator(seed: 42)
        let quiz = QuizSession(pool: pool, limit: 10, using: &rng)
        XCTAssertEqual(quiz.questions.count, 10)
        XCTAssertEqual(Set(quiz.questions.map(\.id)).count, 10)
        XCTAssertTrue(Set(quiz.questions).isSubset(of: Set(pool)))
        XCTAssertEqual(QuizSession(pool: pool, limit: nil).questions.count, 20)
    }

    func testEmptyQuiz() {
        var quiz = QuizSession(questions: [])
        XCTAssertNil(quiz.current)
        XCTAssertNil(quiz.pick(0))
        XCTAssertEqual(quiz.score, 0)
    }
}

final class ContentTests: XCTestCase {
    /// Every bundled content file decodes, and English has the published course size.
    func testBundledContentDecodes() throws {
        let bundle = Bundle(for: ProgressStore.self)
        let urls = try XCTUnwrap(bundle.urls(forResourcesWithExtension: "json", subdirectory: nil))
            .filter { $0.lastPathComponent.hasPrefix("content_") }
        XCTAssertFalse(urls.isEmpty)
        for url in urls {
            let content = try JSONDecoder().decode(CourseContent.self, from: Data(contentsOf: url))
            let moduleIDs = Set(content.modules.map(\.id))
            for q in content.questions {
                XCTAssertTrue(moduleIDs.contains(q.module), "\(q.id) points at unknown module")
                XCTAssertTrue(q.options.indices.contains(q.answer), "\(q.id) answer out of range")
            }
        }
        let english = ContentStore(bundle: bundle)
        XCTAssertEqual(english.modules.count, 12)
        XCTAssertEqual(english.totalLessons, 68)
        XCTAssertEqual(english.content.questions.count, 73)
        XCTAssertEqual(english.content.quickReference.count, 16)
        XCTAssertEqual(english.content.version, 11)
    }

    /// Builds 6 and 7: CPR never waits for a call, no "larger than a coin" threshold, no two-finger chest
    /// thrusts for a choking baby, ventilation is not proof of safety, pain is not the irrigation endpoint,
    /// drowsy is not unresponsive, and 112/999 always asks for the Coastguard. Mirrors tools/check.py.
    func testNoForbiddenPhrases() {
        let content = ContentStore(bundle: Bundle(for: ProgressStore.self)).content
        func texts(_ lesson: Lesson) -> [String] {
            [lesson.title, lesson.intro ?? "", lesson.callout?.title ?? "", lesson.callout?.body ?? ""]
                + lesson.steps.flatMap { [$0.title, $0.body] } + (lesson.keyFacts ?? []).flatMap { [$0.value, $0.label] }
        }
        var items: [(String, [String])] = content.modules.flatMap(\.lessons).map { ($0.id, texts($0)) }
        items += content.questions.map { ($0.id, [$0.prompt, $0.explanation] + $0.options) }
        items += content.quickReference.map { ($0.id, [$0.title] + $0.points) }
        XCTAssertEqual(items.count, 68 + 73 + 16)
        for (id, strings) in items {
            let text = strings.joined(separator: " ").lowercased()
            for phrase in ["mayday has gone", "make sure the mayday", "larger than a coin",
                           "until the space is ventilated", "until the boat is ventilated", "while pain",
                           "if still painful", "recovery position if drowsy", "drowsy: recovery"] {
                XCTAssertFalse(text.contains(phrase), "\(id) contains '\(phrase)'")
            }
            if id == "assessment.confined" {
                XCTAssertFalse(text.contains("take your time"), "assessment.confined says 'take your time'")
            }
            // Builds 7 and 8 (A1): 112 or 999 always comes with the Coastguard and the UK qualification in the same text.
            for string in strings where string.range(of: #"\b(112|999)\b"#, options: .regularExpression) != nil {
                XCTAssertTrue(string.lowercased().contains("coastguard"), "\(id): 112 or 999 without the Coastguard")
                XCTAssertNotNil(string.range(of: #"\bUK\b"#, options: .regularExpression), "\(id): 112 or 999 without 'UK'")
            }
            if ["children.choking", "qr.choking"].contains(id) {
                XCTAssertFalse(text.contains("two fingers"), "\(id) mentions two fingers for choking")
            }
        }
    }

    /// Every illustration named by a lesson is in the asset catalogue, and all 13 are used (build 8 added
    /// child CPR after the baby CPR image and wound packing after the bleeding image).
    func testLessonImagesResolve() {
        let bundle = Bundle(for: ProgressStore.self)
        let english = ContentStore(bundle: bundle)
        let names = Set(english.modules.flatMap(\.lessons).flatMap { $0.images ?? [] })
        XCTAssertEqual(names, ["primary-survey", "airway", "recovery-position", "cpr-adult", "cpr-infant", "aed-pads",
                               "choking", "bleeding", "tourniquet", "auto-injector", "insulation", "child-cpr", "wound-packing"])
        XCTAssertEqual(names.count, 13)
        let lessons = Dictionary(uniqueKeysWithValues: english.modules.flatMap(\.lessons).map { ($0.id, $0) })
        XCTAssertEqual(lessons["children.cpr"]?.images, ["cpr-infant", "child-cpr", "aed-pads"])
        XCTAssertEqual(lessons["bleeding.control"]?.images, ["bleeding", "wound-packing", "tourniquet"])
        for name in names {
            XCTAssertNotNil(UIImage(named: name, in: bundle, compatibleWith: nil), "Missing image: \(name)")
        }
        let primary = english.modules.flatMap(\.lessons).first { $0.id == "assessment.primary" }
        XCTAssertEqual(primary?.images?.first, "primary-survey")
    }

    /// Every SF Symbol named in the content exists on this OS.
    func testContentSymbolsExist() {
        let english = ContentStore(bundle: Bundle(for: ProgressStore.self))
        let symbols = english.modules.map(\.symbol) + english.content.quickReference.map(\.symbol)
        for name in symbols {
            XCTAssertNotNil(UIImage(systemName: name), "Missing SF Symbol: \(name)")
        }
    }
}

/// The CPR rhythm trainer's timing (clinical review: 110/min, 30 compressions, a breath pause
/// long enough for two 1-second breaths without unnecessary interruption).
final class RhythmTrainerTests: XCTestCase {
    func testRateAndCompressions() {
        XCTAssertEqual(RhythmPlan.beatsPerMinute, 110)
        XCTAssertEqual(RhythmPlan.beatInterval, 60.0 / 110.0, accuracy: 0.0001)
        XCTAssertEqual(RhythmPlan.compressions, 30)
    }

    func testBreathPauseAllowsTwoOneSecondBreaths() {
        XCTAssertGreaterThanOrEqual(RhythmPlan.breathPause, 3.0)
        XCTAssertLessThanOrEqual(RhythmPlan.breathPause, 4.0)
        XCTAssertEqual(RhythmPlan.breathPause, 6 * 60.0 / 110.0, accuracy: 0.0001)  // about 3.27 s
    }

    /// Walk one full cycle beat by beat and measure each phase.
    func testOneCycle() {
        var beat = 1, compressionBeats = 0, pauseBeats = 0
        repeat {
            if RhythmPlan.isBreathPause(beat) { pauseBeats += 1 } else { compressionBeats += 1 }
            beat = RhythmPlan.next(after: beat)
        } while beat != 1
        XCTAssertEqual(compressionBeats, 30)
        XCTAssertEqual(Double(pauseBeats) * RhythmPlan.beatInterval, RhythmPlan.breathPause, accuracy: 0.0001)
        // 30 compressions at 110/min take about 16.4 s; the whole cycle about 19.6 s.
        XCTAssertEqual(Double(compressionBeats + pauseBeats) * RhythmPlan.beatInterval, 36 * 60.0 / 110.0, accuracy: 0.0001)
    }
}

/// Small deterministic generator so shuffles are repeatable in tests.
struct SeededGenerator: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func next() -> UInt64 {
        state &+= 0x9E3779B97F4A7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58476D1CE4E5B9
        z = (z ^ (z >> 27)) &* 0x94D049BB133111EB
        return z ^ (z >> 31)
    }
}
