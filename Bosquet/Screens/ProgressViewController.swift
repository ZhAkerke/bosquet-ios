//
//  ProgressViewController.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import UIKit

final class ProgressViewController: UIViewController {

    // MARK: - State
    private let store = HabitStore.shared
    private var habits: [Habit] = []

    // MARK: - Outlets
    @IBOutlet private weak var levelNumberLabel: UILabel!
    @IBOutlet private weak var stageLabel: UILabel!
    @IBOutlet private weak var xpLabel: UILabel!
    @IBOutlet private weak var xpProgressView: UIProgressView!
    @IBOutlet private weak var activeLabel: UILabel!
    @IBOutlet private weak var checkInsLabel: UILabel!
    @IBOutlet private weak var streakLabel: UILabel!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var emptyLabel: UILabel!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Progress"
        tableView.dataSource = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        habits = store.habits
        refresh()
    }

    // MARK: - Showing the numbers
    private func refresh() {
        let xp = store.totalXP
        let level = Level.level(forXP: xp)

        levelNumberLabel.text = "LEVEL \(level.rawValue + 1)"
        stageLabel.text = level.title
        xpProgressView.progress = Level.progress(forXP: xp)
        if let next = level.next {
            xpLabel.text = "\(xp) / \(next.minimumXP) XP"
        } else {
            xpLabel.text = "\(xp) XP"
        }

        activeLabel.text = "\(habits.count)\nActive habits"
        checkInsLabel.text = "\(store.totalCheckIns)\nCheck-ins"
        streakLabel.text = "\(store.bestStreak)\nBest streak"

        emptyLabel.isHidden = !habits.isEmpty
        tableView.reloadData()
    }
}

// MARK: - Table view
extension ProgressViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        habits.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ActiveHabitCell",
                                                       for: indexPath) as? ActiveHabitCell else {
            return UITableViewCell()
        }
        cell.configure(with: habits[indexPath.row])
        return cell
    }
}
