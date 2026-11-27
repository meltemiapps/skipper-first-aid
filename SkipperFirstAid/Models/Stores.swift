import Foundation
import Observation

/// Loads course content for the app's current language, falling back to English
/// until a reviewed translation of the content is bundled.
@Observable
final class ContentStore {
    let content: CourseContent
    /// True when the UI language has no reviewed content file yet and English is shown.
    let isFallback: Bool

    init(bundle: Bundle = .main) {
        let language = bundle.preferredLocalizations.first ?? "en"
        if let localised = Self.load(language, from: bundle) {
            content = localised
            isFallback = false
        } else if let english = Self.load("en", from: bundle) {
            content = english
            isFallback = language != "en"
        } else {
            fatalError("content_en.json is missing from the app bundle")
        }
    }

    private static func load(_ code: String, from bundle: Bundle) -> CourseContent? {
        guard let url = bundle.url(forResource: "content_\(code)", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return nil }
        do {
            return try JSONDecoder().decode(CourseContent.self, from: data)
        } catch {
            assertionFailure("Could not decode content_\(code).json: \(error)")
            return nil
        }
    }

    var modules: [Module] { content.modules }

    var totalLessons: Int { modules.reduce(0) { $0 + $1.lessons.count } }

    func module(id: String) -> Module? { modules.first { $0.id == id } }

    func questions(for moduleID: String?) -> [Question] {
        guard let moduleID else { return content.questions }
        return content.questions.filter { $0.module == moduleID }
    }
}

enum ModuleState {
    case notStarted, inProgress, done
}

/// Lesson completion, stored on device only (UserDefaults). Nothing leaves the device.
@Observable
final class ProgressStore {
    private let key = "completedLessons"
    private let defaults: UserDefaults
    private(set) var completed: Set<String>

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        completed = Set(defaults.stringArray(forKey: key) ?? [])
    }

    func isComplete(_ lesson: Lesson) -> Bool { completed.contains(lesson.id) }

    func setComplete(_ lesson: Lesson, _ value: Bool) {
        if value { completed.insert(lesson.id) } else { completed.remove(lesson.id) }
        defaults.set(Array(completed), forKey: key)
    }

    func reset() {
        completed.removeAll()
        defaults.removeObject(forKey: key)
    }

    func state(of module: Module) -> ModuleState {
        let done = module.lessons.filter { completed.contains($0.id) }.count
        if done == 0 { return .notStarted }
        return done == module.lessons.count ? .done : .inProgress
    }

    func completedModules(in modules: [Module]) -> Int {
        modules.filter { state(of: $0) == .done }.count
    }

    func completedLessons(in modules: [Module]) -> Int {
        modules.flatMap(\.lessons).filter { completed.contains($0.id) }.count
    }

    /// The first lesson not yet completed, in course order.
    func nextLesson(in modules: [Module]) -> (Module, Lesson)? {
        for module in modules {
            if let lesson = module.lessons.first(where: { !completed.contains($0.id) }) {
                return (module, lesson)
            }
        }
        return nil
    }
}

/// User preferences for units. "Automatic" follows the device region.
@Observable
final class SettingsStore {
    private let defaults: UserDefaults

    var temperature: TemperaturePreference {
        didSet { defaults.set(temperature.rawValue, forKey: "temperatureUnit") }
    }

    var length: LengthPreference {
        didSet { defaults.set(length.rawValue, forKey: "lengthUnit") }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        temperature = TemperaturePreference(rawValue: defaults.string(forKey: "temperatureUnit") ?? "") ?? .automatic
        length = LengthPreference(rawValue: defaults.string(forKey: "lengthUnit") ?? "") ?? .automatic
    }

    var units: UnitFormatter { UnitFormatter(temperature: temperature, length: length) }
}
