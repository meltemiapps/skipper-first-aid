import Foundation

/// Values to set before publishing. Kept in one place so forks can change them easily.
enum AppConfig {
    /// Public URL of the hosted privacy policy (required by the App Store).
    /// Hosted copy of PRIVACY_POLICY.md.
    static let privacyPolicyURL = URL(string: "https://meltemiapps.co.uk/skipper-first-aid/privacy/")!

    /// Public source repository (MIT licence).
    static let sourceCodeURL = URL(string: "https://github.com/meltemiapps/skipper-first-aid")!

    /// Support address shown in About.
    static let supportEmail = "support@meltemiapps.co.uk"

    static var supportMailURL: URL {
        URL(string: "mailto:\(supportEmail)")!
    }

    static var versionString: String {
        let info = Bundle.main.infoDictionary
        let version = info?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = info?["CFBundleVersion"] as? String ?? "1"
        return "\(version) (\(build))"
    }
}
