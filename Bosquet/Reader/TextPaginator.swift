//
//  TextPaginator.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 18.12.2026.
//

import Foundation

struct TextPaginator {

    static func stripBoilerplate(_ text: String) -> String {
        let cleaned = text.replacingOccurrences(of: "\r\n", with: "\n")
        var lines = cleaned.components(separatedBy: "\n")

        if let start = lines.firstIndex(where: { $0.contains("*** START OF") }) {
            lines = Array(lines[(start + 1)...])
        }
        if let end = lines.firstIndex(where: { $0.contains("*** END OF") }) {
            lines = Array(lines[..<end])
        }
        return lines.joined(separator: "\n")
    }

    static func pages(from text: String, targetSize: Int = 2500) -> [String] {
        var pages: [String] = []
        var current = ""

        for paragraph in text.components(separatedBy: "\n\n") {
            let flowing = paragraph
                .replacingOccurrences(of: "\n", with: " ")
                .trimmingCharacters(in: .whitespaces)
            if flowing.isEmpty { continue }

            current += flowing + "\n\n"
            if current.count >= targetSize {
                pages.append(current.trimmingCharacters(in: .whitespacesAndNewlines))
                current = ""
            }
        }

        let rest = current.trimmingCharacters(in: .whitespacesAndNewlines)
        if !rest.isEmpty { pages.append(rest) }
        return pages
    }
}
