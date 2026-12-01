import Foundation

/// Course content, loaded from `content_<language>.json` in the app bundle.
/// Text may contain unit tokens such as `{temp:35}` or `{cm:5-6}`; see `UnitFormatter`.
struct CourseContent: Decodable {
    let version: Int
    let modules: [Module]
    let questions: [Question]
    let quickReference: [QuickRefCard]
}

struct Module: Decodable, Identifiable, Hashable {
    let id: String
    let title: String
    let summary: String
    let symbol: String
    let lessons: [Lesson]
}

struct Lesson: Decodable, Identifiable, Hashable {
    let id: String
    let title: String
    let intro: String?
    let keyFacts: [KeyFact]?
    let steps: [Step]
    let callout: Callout?
    /// Names of illustrations in the asset catalogue, shown under the intro.
    /// (`sources` and `reviewed` in the JSON are review metadata and are not decoded.)
    let images: [String]?
}

struct KeyFact: Decodable, Hashable {
    let value: String
    let label: String
}

struct Step: Decodable, Hashable {
    let title: String
    let body: String
}

struct Callout: Decodable, Hashable {
    let title: String
    let body: String
}

struct Question: Decodable, Identifiable, Hashable {
    let id: String
    let module: String
    let prompt: String
    let options: [String]
    let answer: Int
    let explanation: String
}

struct QuickRefCard: Decodable, Identifiable, Hashable {
    let id: String
    let title: String
    let symbol: String
    let points: [String]
}
