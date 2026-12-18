//
//  BookCatalog.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 17.12.2026.
//

import Foundation

enum BookCatalog {

    static let entries: [Int: (title: String, author: String)] = [
        120: ("Treasure Island", "Stevenson, Robert Louis"),
        76: ("Adventures of Huckleberry Finn", "Twain, Mark"),
        2701: ("Moby Dick; Or, The Whale", "Melville, Herman"),
        521: ("Robinson Crusoe", "Defoe, Daniel"),
        236: ("The Jungle Book", "Kipling, Rudyard"),
        78: ("Tarzan of the Apes", "Burroughs, Edgar Rice"),
        1661: ("The Adventures of Sherlock Holmes", "Doyle, Arthur Conan"),
        2852: ("The Hound of the Baskervilles", "Doyle, Arthur Conan"),
        863: ("The Mysterious Affair at Styles", "Christie, Agatha"),
        583: ("The Woman in White", "Collins, Wilkie"),
        155: ("The Moonstone", "Collins, Wilkie"),
        204: ("The Innocence of Father Brown", "Chesterton, G. K."),
        84: ("Frankenstein; Or, The Modern Prometheus", "Shelley, Mary Wollstonecraft"),
        35: ("The Time Machine", "Wells, H. G."),
        36: ("The War of the Worlds", "Wells, H. G."),
        62: ("A Princess of Mars", "Burroughs, Edgar Rice"),
        5230: ("The Invisible Man", "Wells, H. G."),
        139: ("The Lost World", "Doyle, Arthur Conan"),
        345: ("Dracula", "Stoker, Bram"),
        43: ("The Strange Case of Dr. Jekyll and Mr. Hyde", "Stevenson, Robert Louis"),
        174: ("The Picture of Dorian Gray", "Wilde, Oscar"),
        10007: ("Carmilla", "Le Fanu, Joseph Sheridan"),
        209: ("The Turn of the Screw", "James, Henry"),
        2680: ("Meditations", "Marcus Aurelius"),
        4363: ("Beyond Good and Evil", "Nietzsche, Friedrich Wilhelm"),
        1497: ("The Republic", "Plato"),
        1998: ("Thus Spake Zarathustra", "Nietzsche, Friedrich Wilhelm"),
        45109: ("The Enchiridion", "Epictetus"),
        11224: ("Utilitarianism", "Mill, John Stuart"),
        1342: ("Pride and Prejudice", "Austen, Jane"),
        844: ("The Importance of Being Earnest", "Wilde, Oscar"),
        11: ("Alice's Adventures in Wonderland", "Carroll, Lewis"),
        74: ("The Adventures of Tom Sawyer", "Twain, Mark"),
        308: ("Three Men in a Boat", "Jerome, Jerome K."),
        19942: ("Candide", "Voltaire")
    ]

    static func books(for module: HabitModule) -> [Book] {
        var books: [Book] = []
        for id in module.bookIDs {
            let info = entries[id] ?? (title: "Book \(id)", author: "Unknown")
            let base = "https://www.gutenberg.org/cache/epub/\(id)/pg\(id)"
            books.append(Book(id: id,
                              title: info.title,
                              authors: [Author(name: info.author)],
                              formats: ["image/jpeg": base + ".cover.medium.jpg",
                                        "text/plain; charset=utf-8": base + ".txt"]))
        }
        return books
    }
}
