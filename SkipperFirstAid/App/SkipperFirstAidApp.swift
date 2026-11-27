import SwiftUI

@main
struct SkipperFirstAidApp: App {
    @State private var content = ContentStore()
    @State private var progress = ProgressStore()
    @State private var settings = SettingsStore()
    @AppStorage("hasAcknowledgedDisclaimer") private var acknowledged = false

    init() {
        // UI tests start from a clean install state (welcome screen, no progress).
        if ProcessInfo.processInfo.arguments.contains("-uiTestReset") {
            for key in ["hasAcknowledgedDisclaimer", "completedLessons", "temperatureUnit", "lengthUnit"] {
                UserDefaults.standard.removeObject(forKey: key)
            }
            _progress = State(initialValue: ProgressStore())
            _settings = State(initialValue: SettingsStore())
        }
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if acknowledged {
                    RootTabView()
                } else {
                    WelcomeView()
                }
            }
            .environment(content)
            .environment(progress)
            .environment(settings)
            .tint(Theme.orange)
            .preferredColorScheme(.dark)
        }
    }
}

/// Five tabs. On iOS 26 the system tab bar is drawn in Liquid Glass automatically.
/// The Learn tab is a split view: sidebar, lesson list and lesson side by side on iPad,
/// collapsing to a normal navigation stack on iPhone.
struct RootTabView: View {
    enum Tab: String { case home, learn, quiz, quickRef, settings }

    /// Opens on Home. The `-startTab <name>` launch argument (used for App Store screenshots)
    /// opens another tab instead.
    @State private var selection = Tab(rawValue: UserDefaults.standard.string(forKey: "startTab") ?? "") ?? .home

    var body: some View {
        TabView(selection: $selection) {
            NavigationStack { HomeView() }
                .tabItem { Label("tab.home", systemImage: "house") }
                .tag(Tab.home)
            LearnView()
                .tabItem { Label("tab.learn", systemImage: "book") }
                .tag(Tab.learn)
            NavigationStack { QuizHomeView() }
                .tabItem { Label("tab.quiz", systemImage: "checkmark.circle") }
                .tag(Tab.quiz)
            NavigationStack { QuickRefView() }
                .tabItem { Label("tab.quickRef", systemImage: "exclamationmark.triangle") }
                .tag(Tab.quickRef)
            NavigationStack { SettingsView() }
                .tabItem { Label("settings.title", systemImage: "gearshape") }
                .tag(Tab.settings)
        }
    }
}
