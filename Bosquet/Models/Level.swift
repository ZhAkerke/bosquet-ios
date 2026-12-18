//
//  Level.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 18.12.2026.
//

import Foundation

enum XPRules {
    static let perCheckIn = 10
    static let completionBonus = 50
}

enum Level: Int, CaseIterable {
    case graine, pousse, jeuneArbre, arbre, bosquet

    var title: String {
        switch self {
        case .graine: return "Graine"
        case .pousse: return "Pousse"
        case .jeuneArbre: return "Jeune arbre"
        case .arbre: return "Arbre"
        case .bosquet: return "Bosquet"
        }
    }

    var minimumXP: Int {
        switch self {
        case .graine: return 0
        case .pousse: return 100
        case .jeuneArbre: return 200
        case .arbre: return 400
        case .bosquet: return 700
        }
    }

    var next: Level? { Level(rawValue: rawValue + 1) }

    static func level(forXP xp: Int) -> Level {
        var result = Level.graine
        for level in Level.allCases where xp >= level.minimumXP {
            result = level
        }
        return result
    }

    static func progress(forXP xp: Int) -> Float {
        guard let next = level(forXP: xp).next else { return 1 }
        return Float(xp) / Float(next.minimumXP)
    }
}
