import Foundation

/// Every whitespace-separated word must occur in at least one searchable field.
public enum LibrarySearch {
    public static func matches(_ query: String, fields: [String]) -> Bool {
        let words = query.split(whereSeparator: { $0.isWhitespace })
        return words.allSatisfy { word in
            fields.contains { field in
                field.range(of: String(word), options: [.caseInsensitive, .diacriticInsensitive], locale: .current) != nil
            }
        }
    }
}
