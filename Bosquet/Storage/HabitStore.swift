//
//  HabitStore.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 17.12.2026.
//

import Foundation

final class HabitStore {
    static let shared = HabitStore()

    private let defaults: UserDefaults
    private let key = "habits"
    private(set) var habits: [Habit] = []

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        load()
    }

    func habit(forBookID id: Int) -> Habit? {
        habits.first { $0.bookID == id }
    }

    func save(_ habit: Habit) {
        if let index = habits.firstIndex(where: { $0.bookID == habit.bookID }) {
            habits[index] = habit
        } else {
            habits.append(habit)
        }
        persist()
    }

    private func load() {
        guard let data = defaults.data(forKey: key),
              let saved = try? JSONDecoder().decode([Habit].self, from: data) else { return }
        habits = saved
    }

    private func persist() {
        guard let data = try? JSONEncoder().encode(habits) else { return }
        defaults.set(data, forKey: key)
    }
    
    // MARK: - Totals (used by the Day Complete popup and the Progress tab)
    var totalXP: Int {
        var xp = 0
        for habit in habits {
            xp += habit.xpEarned
        }
        return xp
    }

    var currentLevel: Level { Level.level(forXP: totalXP) }

    var totalCheckIns: Int {
        var count = 0
        for habit in habits {
            count += habit.completedCount
        }
        return count
    }
    
    var bestStreak: Int {
        var best = 0
        for habit in habits {
            best = max(best, habit.bestStreak)
        }
        return best
    }
}
