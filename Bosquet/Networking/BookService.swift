//
//  BookService.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 16.12.2026.
//

import Foundation

protocol BookServicing {
    func fetchBooks(for module: HabitModule,
                    completion: @escaping (Result<[Book], Error>) -> Void)
}

final class BookService: BookServicing {

    func fetchBooks(for module: HabitModule,
                    completion: @escaping (Result<[Book], Error>) -> Void) {

        let ids = module.bookIDs.map { String($0) }.joined(separator: ",")
        var components = URLComponents()
        components.scheme = "https"
        components.host = "gutendex.com"
        components.path = "/books"
        components.queryItems = [URLQueryItem(name: "ids", value: ids)]
        guard let url = components.url else {
            completion(.failure(NetworkError.invalidURL))
            return
        }

        var request = URLRequest(url: url)
        request.timeoutInterval = 15
        URLSession.shared.dataTask(with: request) { data, response, error in
            let result: Result<[Book], Error>

            if let error = error {
                result = .failure(error)
            } else if let http = response as? HTTPURLResponse,
                      !(200..<300).contains(http.statusCode) {
                result = .failure(NetworkError.badStatus(http.statusCode))
            } else if let data = data {
                do {
                    let decoded = try JSONDecoder().decode(BooksResponse.self, from: data)
                
                    let ordered = decoded.results.sorted {
                        (module.bookIDs.firstIndex(of: $0.id) ?? 0) < (module.bookIDs.firstIndex(of: $1.id) ?? 0)
                    }
                    result = .success(ordered)
                } catch {
                    result = .failure(error)
                }
            } else {
                result = .failure(NetworkError.emptyResponse)
            }

            DispatchQueue.main.async { completion(result) }
        }.resume() 
    }
}
