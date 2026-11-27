import Foundation
import SwiftUI

enum TemperaturePreference: String, CaseIterable, Identifiable {
    case automatic, celsius, fahrenheit
    var id: String { rawValue }

    var label: LocalizedStringKey {
        switch self {
        case .automatic: "settings.automatic"
        case .celsius: "°C"
        case .fahrenheit: "°F"
        }
    }
}

enum LengthPreference: String, CaseIterable, Identifiable {
    case automatic, metric, imperial
    var id: String { rawValue }

    var label: LocalizedStringKey {
        switch self {
        case .automatic: "settings.automatic"
        case .metric: "cm · m"
        case .imperial: "in · ft"
        }
    }
}

/// Replaces unit tokens in content text with values in the user's preferred units.
///
/// Supported tokens (single values or ranges):
/// - `{temp:35}` Celsius value  → "35 °C" or "95 °F"
/// - `{cm:5-6}`  centimetres    → "5–6 cm" or "2–2.4 in"
/// - `{m:2}`     metres         → "2 m" or "7 ft"
///
/// First aid only needs body/water temperature and short lengths, so distance
/// (km/miles), weight and pressure units are deliberately not included.
struct UnitFormatter {
    let fahrenheit: Bool
    let imperial: Bool
    let locale: Locale

    init(temperature: TemperaturePreference, length: LengthPreference, locale: Locale = .current) {
        self.locale = locale
        let isUS = locale.measurementSystem == .us
        switch temperature {
        case .automatic: fahrenheit = isUS
        case .celsius: fahrenheit = false
        case .fahrenheit: fahrenheit = true
        }
        switch length {
        case .automatic: imperial = isUS
        case .metric: imperial = false
        case .imperial: imperial = true
        }
    }

    private static let regex = try! NSRegularExpression(
        pattern: #"\{(temp|cm|m):([0-9.]+)(?:-([0-9.]+))?\}"#
    )

    func render(_ text: String) -> String {
        let source = text as NSString
        let matches = Self.regex.matches(in: text, range: NSRange(location: 0, length: source.length))
        guard !matches.isEmpty else { return text }
        var result = text as NSString
        for match in matches.reversed() {
            let kind = source.substring(with: match.range(at: 1))
            let low = Double(source.substring(with: match.range(at: 2))) ?? 0
            let highRange = match.range(at: 3)
            let high = highRange.location == NSNotFound ? nil : Double(source.substring(with: highRange))
            result = result.replacingCharacters(in: match.range, with: format(kind, low, high)) as NSString
        }
        return result as String
    }

    private func format(_ kind: String, _ low: Double, _ high: Double?) -> String {
        let convert: (Double) -> Double
        let symbol: String
        let decimals: Int
        switch kind {
        case "temp":
            convert = fahrenheit ? { $0 * 9 / 5 + 32 } : { $0 }
            symbol = fahrenheit ? "°F" : "°C"
            decimals = 0
        case "cm":
            convert = imperial ? { $0 / 2.54 } : { $0 }
            symbol = imperial ? "in" : "cm"
            decimals = 1
        default: // "m"
            convert = imperial ? { $0 * 3.28084 } : { $0 }
            symbol = imperial ? "ft" : "m"
            decimals = 0
        }
        let value: String
        if let high {
            value = "\(number(convert(low), decimals))–\(number(convert(high), decimals))"
        } else {
            value = number(convert(low), decimals)
        }
        return "\(value)\u{00A0}\(symbol)"
    }

    private func number(_ value: Double, _ decimals: Int) -> String {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = decimals
        return formatter.string(from: NSNumber(value: value)) ?? String(value)
    }
}
