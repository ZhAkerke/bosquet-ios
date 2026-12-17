//
//  Book.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import Foundation

struct BooksResponse: Decodable {
    let results: [Book]
}

struct Author: Decodable {
    let name: String

    var displayName: String {
        let parts = name.components(separatedBy: ", ")
        return parts.count == 2 ? parts[1] + " " + parts[0] : name
    }
}

struct Book: Decodable {
    let id: Int
    let title: String
    let authors: [Author]
    let formats: [String: String]   

    var authorName: String {
        authors.first?.displayName ?? "Unknown"
    }

    var coverURL: URL? {
        guard let text = formats["image/jpeg"] else { return nil }
        return URL(string: text)
    }

    var textURL: URL? {
        if let utf8 = formats["text/plain; charset=utf-8"] {
            return URL(string: utf8)
        }
        for (type, text) in formats where type.hasPrefix("text/plain") {
            return URL(string: text)
        }
        return nil
    }
}
