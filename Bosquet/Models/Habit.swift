//
//  Habit.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 17.12.2026.
//

import Foundation

enum TimeOfDay: String, Codable, CaseIterable {
    case morning, afternoon, evening
}

enum DayState {
    case done
    case today
    case upcoming
}

struct Habit: Codable {
    let bookID: Int
    let title: String
    let author: String
    let coverURL: URL?
    let textURL: URL?
    var startDate: Date
    var completedDates: [Date] = []
    var timeOfDay: TimeOfDay = .morning
    var reminderOn = false
    var note = ""
    var lastPage = 0

    static let durationDays = 30

    var completedCount: Int { completedDates.count }
    var isFinished: Bool { completedCount >= Habit.durationDays }

    func canCheckIn(now: Date = Date(), calendar: Calendar = .current) -> Bool {
        guard !isFinished else { return false }
        guard let last = completedDates.last else { return true }
        return !calendar.isDate(last, inSameDayAs: now)
    }

    mutating func checkIn(now: Date = Date()) {
        guard canCheckIn(now: now) else { return }
        completedDates.append(now)
    }
    
    // MARK: - XP
    var xpEarned: Int {
        completedCount * XPRules.perCheckIn + (isFinished ? XPRules.completionBonus : 0)
    }

    var xpForLastCheckIn: Int {
        XPRules.perCheckIn + (isFinished ? XPRules.completionBonus : 0)
    }
    
    func state(forDay day: Int, now: Date = Date()) -> DayState {
        if day <= completedCount { return .done }
        if day == completedCount + 1 && canCheckIn(now: now) { return .today }
        return .upcoming
    }
    
    var bestStreak: Int {
        let calendar = Calendar.current
        let days = completedDates.map { calendar.startOfDay(for: $0) }.sorted()
        var best = 0
        var run = 0
        var previousDay: Date?
        for day in days {
            if let previousDay = previousDay,
               let expected = calendar.date(byAdding: .day, value: 1, to: previousDay),
               calendar.isDate(day, inSameDayAs: expected) {
                run += 1
            } else {
                run = 1
            }
            best = max(best, run)
            previousDay = day
        }
        return best
    }
}
