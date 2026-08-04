import Foundation

/// Rebranding of server-provided localization values.
///
/// Localized UI text is served by the API as a langpack and is only backed by the
/// bundled `en.lproj/Localizable.strings` when the downloaded pack is missing a key.
/// That means editing the bundled strings is not enough to rebrand the UI: as soon as
/// a langpack is fetched its values take precedence, and those values still carry the
/// upstream brand name.
///
/// Renaming the affected localization keys is not a workable alternative — only 21 of
/// the ~552 branded entries have the brand in the key name, and renaming a key drops
/// the server translation for every language. Instead every value is rewritten as the
/// langpack is loaded, which keeps the translations intact.
///
/// Host names (`telegram.org`, `telegram.me`, `telegram.dog`), `@username` mentions and
/// anything following a `/` (i.e. a `t.me/telegram` style path) are deliberately left
/// alone so that links embedded in localized text keep working.

private let latinBrandRegex: NSRegularExpression? = try? NSRegularExpression(
    pattern: "(?<![@/])[Tt][Ee][Ll][Ee][Gg][Rr][Aa][Mm](?!\\.(?:org|me|dog|com))",
    options: []
)

/// Transliterations of the brand used by langpacks that do not write it in Latin script.
/// Deliberately excludes generic words (e.g. the Chinese 电报, which also means
/// "telegram" as in a wired message) to avoid corrupting unrelated text.
private let brandTransliterations: [(needle: String, replacement: String)] = [
    ("ТЕЛЕГРАМ", "ФЛОУГРАМ"),
    ("Телеграм", "Флоуграм"),
    ("телеграм", "флоуграм"),
    ("تليجرام", "فلوجرام"),
    ("تلغرام", "فلوغرام"),
    ("تلگرام", "فلوگرام"),
    ("טלגרם", "פלוגרם"),
    ("टेलीग्राम", "फ्लोग्राम"),
    ("テレグラム", "フローグラム"),
    ("텔레그램", "플로우그램")
]

private let brandTargetCharacters = Array("flowgram")

private func brandReplacement(matching source: String) -> String {
    var result = ""
    for (index, character) in source.enumerated() {
        guard index < brandTargetCharacters.count else {
            break
        }
        let replacement = brandTargetCharacters[index]
        if character.isUppercase {
            result.append(contentsOf: String(replacement).uppercased())
        } else {
            result.append(replacement)
        }
    }
    return result
}

private func rebrandLatinOccurrences(in value: String) -> String {
    guard let regex = latinBrandRegex else {
        return value
    }
    let nsValue = value as NSString
    let matches = regex.matches(in: value, options: [], range: NSRange(location: 0, length: nsValue.length))
    if matches.isEmpty {
        return value
    }
    let result = NSMutableString(string: value)
    for match in matches.reversed() {
        let matched = nsValue.substring(with: match.range)
        result.replaceCharacters(in: match.range, with: brandReplacement(matching: matched))
    }
    return result as String
}

/// Rewrites a single localized value so that it carries the Flowgram brand.
public func rebrandedLocalizedValue(_ value: String) -> String {
    var result = value

    if result.range(of: "elegram", options: .caseInsensitive) != nil {
        result = rebrandLatinOccurrences(in: result)
    }

    if result.utf8.contains(where: { $0 >= 0x80 }) {
        for (needle, replacement) in brandTransliterations where result.contains(needle) {
            result = result.replacingOccurrences(of: needle, with: replacement)
        }
    }

    return result
}
