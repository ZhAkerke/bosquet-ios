//
//  DayCompleteViewController.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import UIKit

enum CompletionKind {
    case dayDone
    case levelUp(Level)
}

final class DayCompleteViewController: UIViewController {

    // MARK: - Set by the detail screen before this one appears
    var kind: CompletionKind = .dayDone
    var dayNumber = 1
    var earnedXP = 0
    var totalXP = 0

    // MARK: - Outlets
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var xpLabel: UILabel!
    @IBOutlet private weak var stageLabel: UILabel!
    @IBOutlet private weak var progressView: UIProgressView!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        if let sheet = sheetPresentationController {
            sheet.detents = [.medium()]
            sheet.prefersGrabberVisible = true
        }

        switch kind {
        case .dayDone:
            titleLabel.text = "Day \(dayNumber) complete"
        case .levelUp(let newLevel):
            titleLabel.text = "You reached \(newLevel.title)!"
        }

        xpLabel.text = "+\(earnedXP) XP"
        progressView.progress = Level.progress(forXP: totalXP)

        let level = Level.level(forXP: totalXP)
        if let next = level.next {
            stageLabel.text = "\(level.title) → \(next.title)"
        } else {
            stageLabel.text = level.title
        }
    }

    // MARK: - Actions
    @IBAction private func continueTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
}
