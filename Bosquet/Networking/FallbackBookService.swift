//
//  FallbackBookService.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 17.12.2026.
//

import Foundation

final class SavedCopyBookService: BookServicing {
    func fetchBooks(for module: HabitModule,
                    completion: @escaping (Result<[Book], Error>) -> Void) {
        completion(.success(BookCatalog.books(for: module)))
    }
}

final class FallbackBookService: BookServicing {
    private let primary: BookServicing
    private let backup: BookServicing?

    init(primary: BookServicing = BookService(),
         backup: BookServicing? = SavedCopyBookService()) {
        self.primary = primary
        self.backup = backup
    }

    func fetchBooks(for module: HabitModule,
                    completion: @escaping (Result<[Book], Error>) -> Void) {
        let backup = self.backup
        primary.fetchBooks(for: module) { result in
            switch result {
            case .success:
                completion(result)
            case .failure:
                if let backup = backup {
                    backup.fetchBooks(for: module, completion: completion)
                } else {
                    completion(result)
                }
            }
        }
    }
}
