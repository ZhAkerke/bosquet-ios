//
//  HabitDetailViewController.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import UIKit
import Kingfisher

final class HabitDetailViewController: UIViewController {

    // MARK: - Set by the list screen before this one appears
    var book: Book?

    // MARK: - State
    private let store = HabitStore.shared
    private var habit: Habit?

    // MARK: - Outlets
    @IBOutlet private weak var coverImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var authorLabel: UILabel!
    @IBOutlet private weak var descriptionLabel: UILabel!
    @IBOutlet private weak var statusLabel: UILabel!
    @IBOutlet private weak var readButton: UIButton!
    @IBOutlet private weak var primaryButton: UIButton!
    @IBOutlet private weak var gridView: UICollectionView!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let book = book else { return }

        navigationItem.largeTitleDisplayMode = .never
        titleLabel.text = book.title
        authorLabel.text = book.authorName
        descriptionLabel.text = "Build a daily reading habit with \(book.title). Set aside ten minutes to read, reflect, and put what you learn into practice."
        coverImageView.kf.setImage(with: book.coverURL,
                                   placeholder: UIImage(systemName: "photo"))
        gridView.dataSource = self
        gridView.delegate = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard let book = book else { return }
        habit = store.habit(forBookID: book.id)
        updateUI()
    }

    // MARK: - One function decides what the buttons and the status say
    private func updateUI() {
        if let habit = habit {
            statusLabel.text = "\(habit.completedCount) of \(Habit.durationDays) days completed"
            readButton.setTitle("CONTINUE READING", for: .normal)

            let title: String
            if habit.isFinished {
                title = "COMPLETED"
            } else if habit.canCheckIn() {
                title = "CHECK IN TODAY"
            } else {
                title = "CHECKED IN TODAY"
            }
            primaryButton.setTitle(title, for: .normal)
            primaryButton.isEnabled = !habit.isFinished && habit.canCheckIn()
            primaryButton.alpha = primaryButton.isEnabled ? 1 : 0.5
        } else {
            statusLabel.text = "Not started"
            readButton.setTitle("READ", for: .normal)
            primaryButton.setTitle("START HABIT", for: .normal)
            primaryButton.isEnabled = true
            primaryButton.alpha = 1
        }
        gridView.reloadData()
    }

    // MARK: - Actions
    @IBAction private func primaryTapped(_ sender: UIButton) {
        guard var habit = habit else {
            performSegue(withIdentifier: "showSetup", sender: nil)
            return
        }

        guard habit.canCheckIn() else { return }

        let levelBefore = store.currentLevel
        habit.checkIn()
        store.save(habit)
        self.habit = habit
        updateUI()

        let levelAfter = store.currentLevel
        let kind: CompletionKind = levelAfter == levelBefore ? .dayDone : .levelUp(levelAfter)
        performSegue(withIdentifier: "showDayComplete", sender: kind)
    }

    @IBAction private func readTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "showReader", sender: nil)
    }

    // MARK: - Reading progress
    private func saveReadingPage(_ page: Int) {
        guard var habit = habit else { return }   
        habit.lastPage = page
        self.habit = habit
        store.save(habit)
    }
    
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        switch segue.identifier {
        case "showSetup":
            guard let setupVC = segue.destination as? SetupHabitViewController else { return }
            setupVC.book = book
            setupVC.delegate = self
        case "showReader":
            guard let readerVC = segue.destination as? ReaderViewController else { return }
            readerVC.bookTitle = book?.title ?? ""
            readerVC.textURL = book?.textURL
            readerVC.startPage = habit?.lastPage ?? 0
            readerVC.onPageChange = { [weak self] page in
                self?.saveReadingPage(page)
            }
        case "showDayComplete":
            guard let completeVC = segue.destination as? DayCompleteViewController,
                  let kind = sender as? CompletionKind,
                  let habit = habit else { return }
            completeVC.kind = kind
            completeVC.dayNumber = habit.completedCount
            completeVC.earnedXP = habit.xpForLastCheckIn
            completeVC.totalXP = store.totalXP
        default:
            break
        }
    }
}

// MARK: - SetupHabitDelegate
extension HabitDetailViewController: SetupHabitDelegate {
    func setupHabit(_ controller: SetupHabitViewController, didConfirm habit: Habit) {
        store.save(habit)
        self.habit = habit
        updateUI()              
    }
}

// MARK: - 30-day grid
extension HabitDetailViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        Habit.durationDays
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DayCell",
                                                            for: indexPath) as? DayCell else {
            return UICollectionViewCell()
        }
        let day = indexPath.item + 1
        cell.configure(day: day, state: habit?.state(forDay: day) ?? .upcoming)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        CGSize(width: 48, height: 48)
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        let columns: CGFloat = 6
        return (collectionView.bounds.width - columns * 48) / (columns - 1)
    }
}
