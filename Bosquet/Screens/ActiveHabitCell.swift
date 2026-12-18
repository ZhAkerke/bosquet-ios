//
//  ActiveHabitCell.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 18.12.2026.
//

import UIKit

final class ActiveHabitCell: UITableViewCell {
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var dayLabel: UILabel!
    @IBOutlet private weak var progressView: UIProgressView!

    func configure(with habit: Habit) {
        titleLabel.text = habit.title
        dayLabel.text = "Day \(habit.completedCount)/\(Habit.durationDays)"
        progressView.progress = Float(habit.completedCount) / Float(Habit.durationDays)
    }
}
