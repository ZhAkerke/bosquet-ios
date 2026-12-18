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
}
