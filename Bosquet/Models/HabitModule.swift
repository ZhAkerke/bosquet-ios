//
//  HabitModule.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

enum HabitModule: CaseIterable {
    case adventure, mystery, scienceFiction, horror, philosophy, humor

    var title: String {
        switch self {
        case .adventure: return "Adventure"
        case .mystery: return "Mystery"
        case .scienceFiction: return "Science Fiction"
        case .horror: return "Horror"
        case .philosophy: return "Philosophy"
        case .humor: return "Humor"
        }
    }

    var bookIDs: [Int] {
        switch self {
        case .adventure: return [120, 76, 2701, 521, 236, 78]
        case .mystery: return [1661, 2852, 863, 583, 155, 204]
        case .scienceFiction: return [84, 35, 36, 62, 5230, 139]
        case .horror: return [345, 84, 43, 174, 10007, 209]
        case .philosophy: return [2680, 4363, 1497, 1998, 45109, 11224]
        case .humor: return [1342, 844, 11, 74, 308, 19942]
        }
    }

    var symbolName: String {
        switch self {
        case .adventure: return "safari"
        case .mystery: return "magnifyingglass"
        case .scienceFiction: return "sparkles"
        case .horror: return "moon"
        case .philosophy: return "bubble.left"
        case .humor: return "face.smiling"
        }
    }
}
