import Foundation

/// State and scoring for one run through a quiz. Kept out of the view so it can be unit tested.
struct QuizSession {
    private(set) var questions: [Question]
    private(set) var index = 0
    /// The option the user picked for the current question, if any.
    private(set) var picked: Int?
    private(set) var score = 0
    private(set) var finished = false

    init(questions: [Question]) {
        self.questions = questions
    }

    /// Shuffles the pool and keeps at most `limit` questions.
    init<G: RandomNumberGenerator>(pool: [Question], limit: Int?, using generator: inout G) {
        let shuffled = pool.shuffled(using: &generator)
        self.init(questions: limit.map { Array(shuffled.prefix($0)) } ?? shuffled)
    }

    init(pool: [Question], limit: Int?) {
        var generator = SystemRandomNumberGenerator()
        self.init(pool: pool, limit: limit, using: &generator)
    }

    var current: Question? { finished || questions.isEmpty ? nil : questions[index] }
    var isLastQuestion: Bool { index + 1 >= questions.count }
    var hasAnswered: Bool { picked != nil }

    /// Records an answer to the current question. Only the first answer counts.
    /// Returns whether it was correct, or nil if the question was already answered.
    @discardableResult
    mutating func pick(_ option: Int) -> Bool? {
        guard let question = current, picked == nil else { return nil }
        picked = option
        let correct = option == question.answer
        if correct { score += 1 }
        return correct
    }

    /// Moves to the next question, or finishes after the last one. Does nothing until answered.
    mutating func advance() {
        guard picked != nil, !finished else { return }
        if isLastQuestion {
            finished = true
        } else {
            index += 1
            picked = nil
        }
    }
}
