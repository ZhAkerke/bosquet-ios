//
//  NetworkError.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 16.12.2026.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case badStatus(Int)
    case emptyResponse

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "The web address is not valid."
        case .badStatus(let code): return "The server answered with error \(code)."
        case .emptyResponse: return "The server sent nothing back."
        }
    }
}
