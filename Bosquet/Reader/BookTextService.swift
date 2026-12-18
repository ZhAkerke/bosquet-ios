//
//  BookTextService.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 18.12.2026.
//

import Foundation

protocol BookTextServicing {
    func fetchText(from url: URL, completion: @escaping (Result<String, Error>) -> Void)
}

final class BookTextService: BookTextServicing {
    func fetchText(from url: URL, completion: @escaping (Result<String, Error>) -> Void) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
            } else if let http = response as? HTTPURLResponse,
                      !(200..<300).contains(http.statusCode) {
                completion(.failure(NetworkError.badStatus(http.statusCode)))
            } else if let data = data {
                completion(.success(String(decoding: data, as: UTF8.self)))
            } else {
                completion(.failure(NetworkError.emptyResponse))
            }
        }.resume()
    }
}
