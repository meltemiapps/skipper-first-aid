import XCTest

/// Walks the main journey in four languages (including Arabic, right to left)
/// and checks the "unofficial" labelling on Welcome, Home and About.
final class SkipperFirstAidUITests: XCTestCase {
    /// Language code and the word for "unofficial" as it appears in that language's badges.
    private let languages: [(code: String, unofficial: String)] = [
        ("en", "UNOFFICIAL"),
        ("el", "ΑΝΕΠΙΣΗΜ"),
        ("de", "INOFFIZIELL"),
        ("ar", "غير رسمي"),
    ]

    override func setUp() {
        continueAfterFailure = false
    }

    func testJourneyEnglish() { journey(languages[0]) }
    func testJourneyGreek() { journey(languages[1]) }
    func testJourneyGerman() { journey(languages[2]) }
    func testJourneyArabic() { journey(languages[3]) }

    /// Learn tab: pick a module and a lesson in the split view (side by side on iPad,
    /// a pushed stack on iPhone) and check the lesson opens.
    func testLearnSplitView() {
        let app = launch("en")
        acceptDisclaimers(app)
        // iPhone shows a bottom tab bar; iPad (iOS 18+) shows tabs along the top, with a different element type.
        let learnTab = app.descendants(matching: .any)
            .matching(NSPredicate(format: "label == 'Learn' AND (elementType == %d OR elementType == %d)",
                                  XCUIElement.ElementType.button.rawValue, XCUIElement.ElementType.tab.rawValue))
            .firstMatch
        XCTAssertTrue(learnTab.waitForExistence(timeout: 5), "Learn tab not found:\n\(app.debugDescription)")
        learnTab.tap()

        let anyModule = app.descendants(matching: .any).matching(NSPredicate(format: "identifier BEGINSWITH 'learn.module.'")).firstMatch
        XCTAssertTrue(anyModule.waitForExistence(timeout: 5), "module list not visible")

        let lesson = app.descendants(matching: .any).matching(NSPredicate(format: "identifier BEGINSWITH 'learn.lesson.'")).firstMatch
        XCTAssertTrue(lesson.waitForExistence(timeout: 5))
        lesson.tap()

        XCTAssertTrue(element(app, "lesson.quiz").waitForExistence(timeout: 5))
        if app.windows.firstMatch.frame.width > 1000 {
            // iPad landscape/portrait split view: the module list stays on screen next to the lesson.
            XCTAssertTrue(anyModule.exists)
        }
        attach(app, "learn-split")
    }

    // MARK: - Journey

    private func journey(_ language: (code: String, unofficial: String)) {
        let app = launch(language.code)

        // Welcome
        assertUnofficial(app, "welcome.unofficial", language.unofficial)
        acceptDisclaimers(app)

        // Home
        assertUnofficial(app, "home.unofficial", language.unofficial)
        attach(app, "\(language.code)-home")

        // Lesson → quiz: answer one question
        tap(app, "home.continueLesson")
        tap(app, "lesson.quiz")
        tap(app, "quiz.option.0")
        XCTAssertTrue(element(app, "quiz.next").waitForExistence(timeout: 5), "answer feedback did not appear")
        attach(app, "\(language.code)-quiz")
        goBack(app, times: 2)

        // Quick reference
        tap(app, "home.quickRef")
        XCTAssertTrue(element(app, "quickRef.emergency").waitForExistence(timeout: 5))
        // 1.1 card (lesson content is English in every language for now). The cards sit in a
        // LazyVGrid, so later cards only exist once scrolled into view.
        let anaphylaxis = app.staticTexts["Anaphylaxis"].firstMatch
        var swipes = 0
        while !(anaphylaxis.exists && anaphylaxis.isHittable) && swipes < 10 {
            app.swipeUp()
            swipes += 1
        }
        XCTAssertTrue(anaphylaxis.isHittable, "Anaphylaxis card not visible")
        attach(app, "\(language.code)-quickref-anaphylaxis")
        goBack(app, times: 1)

        // About (via the Settings button on Home)
        tap(app, "home.settings")
        tap(app, "settings.about")
        assertUnofficial(app, "about.unofficial", language.unofficial)
        attach(app, "\(language.code)-about")
        app.terminate()

        // 1.2: lesson illustrations, Children › CPR and the Choking card. Lesson content is English
        // in every language for now, so content titles are matched in English.
        let ready = ["-hasAcknowledgedDisclaimer", "YES"]
        let primary = launch(language.code, reset: false, extra: ready + ["-startTab", "learn", "-startLesson", "assessment.primary"])
        let illustration = element(primary, "lesson.illustration.primary-survey")
        scrollTo(primary, illustration)
        attach(primary, "\(language.code)-primary-survey")
        illustration.tap()
        XCTAssertTrue(element(primary, "illustration.full.primary-survey").waitForExistence(timeout: 5), "full-screen illustration did not open")
        tap(primary, "illustration.close")
        primary.terminate()

        let children = launch(language.code, reset: false, extra: ready + ["-startTab", "learn", "-startLesson", "children.cpr"])
        XCTAssertTrue(children.staticTexts["CPR for children and babies"].firstMatch.waitForExistence(timeout: 5), "Children › CPR did not open")
        scrollTo(children, element(children, "lesson.illustration.cpr-infant"))
        attach(children, "\(language.code)-children-cpr")
        // Build 8 (FA-067): the child CPR illustration follows the baby CPR image and is visible.
        let childCPR = element(children, "lesson.illustration.child-cpr")
        scrollTo(children, childCPR)
        XCTAssertTrue(childCPR.exists && childCPR.isHittable, "child CPR illustration not visible")
        attach(children, "\(language.code)-children-cpr-child")
        children.terminate()

        let cards = launch(language.code, reset: false, extra: ready + ["-startTab", "quickRef"])
        XCTAssertTrue(element(cards, "trainer.note").waitForExistence(timeout: 5), "trainer note missing")
        scrollTo(cards, element(cards, "quickRef.card.qr.choking"))
        attach(cards, "\(language.code)-quickref-choking")
        // Build 6 (FA-063): the choking card has six points, adult and paediatric sequences separate.
        scrollTo(cards, text(cards, "Baby under 1: up to 5 back blows face down"))
        scrollTo(cards, text(cards, "No blind finger sweeps. Medical check after any thrusts."))
        attach(cards, "\(language.code)-quickref-choking-end")
        cards.terminate()

        // Build 6 (FA-061): collapse in an enclosed compartment, and the commercial vessels callout.
        let confined = launch(language.code, reset: false, extra: ready + ["-startTab", "learn", "-startLesson", "assessment.confined"])
        XCTAssertTrue(confined.staticTexts["Casualty care in confined spaces"].firstMatch.waitForExistence(timeout: 5),
                      "Confined spaces lesson did not open")
        scrollTo(confined, text(confined, "Collapse in a compartment: do not go in"))
        attach(confined, "\(language.code)-confined-do-not-go-in")
        // Build 7 (FA-061): ventilation is not proof of safety; lifting needs load-rated equipment.
        scrollTo(confined, text(confined, "Ventilation alone does not establish that the compartment is safe."))
        scrollTo(confined, text(confined, "suitable load-rated lifting equipment"))
        attach(confined, "\(language.code)-confined-getting-them-on-deck")
        scrollTo(confined, text(confined, "Enclosed-space entry is regulated"))
        attach(confined, "\(language.code)-confined-callout")
        confined.terminate()

        // Build 6 (FA-064): the redrawn choking illustration in Children › Choking.
        let choking = launch(language.code, reset: false, extra: ready + ["-startTab", "learn", "-startLesson", "children.choking"])
        scrollTo(choking, element(choking, "lesson.illustration.choking"))
        attach(choking, "\(language.code)-children-choking")
        choking.terminate()

        // Build 7 (FA-062): chemical burns, skin and eye irrigation separated.
        let chemical = launch(language.code, reset: false, extra: ready + ["-startTab", "learn", "-startLesson", "burns.chemical"])
        XCTAssertTrue(chemical.staticTexts["Chemical burns and chemicals in the eye"].firstMatch.waitForExistence(timeout: 5),
                      "Chemical burns lesson did not open")
        scrollTo(chemical, text(chemical, "for about an hour"))
        scrollTo(chemical, text(chemical, "Immediately rinse the eye for at least 20 minutes"))
        attach(chemical, "\(language.code)-chemical-burns")
        chemical.terminate()

        // Build 7 (FA-061): the carbon monoxide card.
        let co = launch(language.code, reset: false, extra: ready + ["-startTab", "quickRef"])
        scrollTo(co, element(co, "quickRef.card.qr.co"))
        scrollTo(co, text(co, "Never enter to rescue: ventilation alone does not make it safe."))
        attach(co, "\(language.code)-quickref-co")
        co.terminate()
    }

    /// First static text whose label contains `fragment` (lesson content is English in every language).
    private func text(_ app: XCUIApplication, _ fragment: String) -> XCUIElement {
        app.staticTexts.matching(NSPredicate(format: "label CONTAINS %@", fragment)).firstMatch
    }

    // MARK: - Helpers

    private func launch(_ language: String, reset: Bool = true, extra: [String] = []) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = (reset ? ["-uiTestReset"] : []) + ["-AppleLanguages", "(\(language))", "-AppleLocale", language] + extra
        app.launch()
        return app
    }

    /// Waits for an element, then scrolls until it is on screen.
    private func scrollTo(_ app: XCUIApplication, _ el: XCUIElement, file: StaticString = #filePath, line: UInt = #line) {
        var swipes = 0
        while !(el.exists && el.isHittable) && swipes < 12 {
            if swipes == 0 { _ = el.waitForExistence(timeout: 5) } else { app.swipeUp() }
            swipes += 1
        }
        XCTAssertTrue(el.exists && el.isHittable, "\(el) not visible", file: file, line: line)
    }

    private func acceptDisclaimers(_ app: XCUIApplication) {
        tap(app, "welcome.ack1")
        tap(app, "welcome.ack2")
        tap(app, "welcome.continue")
    }

    private func element(_ app: XCUIApplication, _ id: String) -> XCUIElement {
        app.descendants(matching: .any)[id].firstMatch
    }

    private func tap(_ app: XCUIApplication, _ id: String, file: StaticString = #filePath, line: UInt = #line) {
        let el = element(app, id)
        XCTAssertTrue(el.waitForExistence(timeout: 5), "\(id) not found", file: file, line: line)
        var swipes = 0
        while !el.isHittable && swipes < 8 {
            app.swipeUp()
            swipes += 1
        }
        XCTAssertTrue(el.isHittable, "\(id) not hittable", file: file, line: line)
        el.tap()
    }

    private func assertUnofficial(_ app: XCUIApplication, _ id: String, _ word: String,
                                  file: StaticString = #filePath, line: UInt = #line) {
        let el = element(app, id)
        XCTAssertTrue(el.waitForExistence(timeout: 5), "\(id) not found", file: file, line: line)
        XCTAssertTrue(el.label.localizedUppercase.contains(word.localizedUppercase),
                      "\(id) label '\(el.label)' does not contain '\(word)'", file: file, line: line)
    }

    private func goBack(_ app: XCUIApplication, times: Int) {
        for _ in 0..<times {
            let back = app.navigationBars.buttons.firstMatch
            XCTAssertTrue(back.waitForExistence(timeout: 5), "no back button")
            back.tap()
        }
    }

    private func attach(_ app: XCUIApplication, _ name: String) {
        let shot = XCTAttachment(screenshot: app.screenshot())
        shot.name = name
        shot.lifetime = .keepAlways
        add(shot)
    }
}
