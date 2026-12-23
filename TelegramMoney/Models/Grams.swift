import Foundation

enum Grams {
    /// Splits an amount for display: big whole part, small decimals. 248.5 gives ("248", ",50").
    /// Comma decimals and space grouping, like Telegram.
    static func parts(_ value: Double) -> (whole: String, fraction: String) {
        let text = formatter.string(from: NSNumber(value: value)) ?? "\(value)"
        guard let comma = text.firstIndex(of: ",") else { return (text, "") }
        return (String(text[..<comma]), String(text[comma...]))
    }

    private static let formatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.locale = Locale(identifier: "ru_RU")
        f.groupingSeparator = " "
        f.minimumFractionDigits = 2
        f.maximumFractionDigits = 2
        return f
    }()
}
