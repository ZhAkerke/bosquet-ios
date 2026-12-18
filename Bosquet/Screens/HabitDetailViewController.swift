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
            primaryButton.setTitle("CHECK IN TODAY", for: .normal)
        } else {
            statusLabel.text = "Not started"
            readButton.setTitle("READ", for: .normal)
            primaryButton.setTitle("START HABIT", for: .normal)
        }
    }

    // MARK: - Actions
    @IBAction private func primaryTapped(_ sender: UIButton) {
        if habit == nil {
            performSegue(withIdentifier: "showSetup", sender: nil)
        } else {
            
        }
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
