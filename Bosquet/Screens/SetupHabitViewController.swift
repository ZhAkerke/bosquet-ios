//
//  SetupHabitViewController.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import UIKit

protocol SetupHabitDelegate: AnyObject {
    func setupHabit(_ controller: SetupHabitViewController,
                    didConfirm habit: Habit)
}

final class SetupHabitViewController: UIViewController {

    // MARK: - Set by the detail screen before this one appears
    var book: Book?
    weak var delegate: SetupHabitDelegate?

    // MARK: - Outlets
    @IBOutlet private weak var nameField: UITextField!
    @IBOutlet private weak var timeOfDayControl: UISegmentedControl!
    @IBOutlet private weak var reminderSwitch: UISwitch!
    @IBOutlet private weak var noteTextView: UITextView!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Set up your habit"
        nameField.text = book?.title

        let tap = UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing(_:)))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    // MARK: - Actions
    @IBAction private func confirmTapped(_ sender: UIButton) {
        guard let book = book else { return }

        let index = max(timeOfDayControl.selectedSegmentIndex, 0)
        let name = nameField.text ?? ""

        let habit = Habit(bookID: book.id,
                          title: name.isEmpty ? book.title : name,
                          author: book.authorName,
                          coverURL: book.coverURL,
                          textURL: book.textURL,
                          startDate: Date(),
                          timeOfDay: TimeOfDay.allCases[index],
                          reminderOn: reminderSwitch.isOn,
                          note: noteTextView.text ?? "")

        delegate?.setupHabit(self, didConfirm: habit)
        navigationController?.popViewController(animated: true)  
    }
}
