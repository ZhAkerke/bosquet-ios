//
//  HabitListViewController.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import UIKit

final class HabitListViewController: UIViewController {

    var module: HabitModule = .adventure

    private let service: BookServicing = FallbackBookService()
    private var books: [Book] = []

    // MARK: - Outlets
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var emptyLabel: UILabel!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = module.title
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 104
        loadBooks()
    }

    // MARK: - Loading
    private func loadBooks() {
        render(.loading)
        service.fetchBooks(for: module) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let books):
                self.books = books
                self.render(books.isEmpty ? .empty : .loaded)
            case .failure(let error):
                self.render(.error(error.localizedDescription))
            }
        }
    }

    // MARK: - One function decides what the user sees
    private func render(_ state: ScreenState) {
        switch state {
        case .loading:
            activityIndicator.startAnimating()
            tableView.isHidden = true
            emptyLabel.isHidden = true
        case .loaded:
            activityIndicator.stopAnimating()
            tableView.isHidden = false
            emptyLabel.isHidden = true
            tableView.reloadData()
        case .empty:
            activityIndicator.stopAnimating()
            tableView.isHidden = true
            emptyLabel.isHidden = false
        case .error(let message):
            activityIndicator.stopAnimating()
            tableView.isHidden = true
            showError(message)
        }
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Couldn't load books",
                                      message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { [weak self] _ in
            self?.loadBooks()
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "showDetail",
              let detailVC = segue.destination as? HabitDetailViewController,
              let book = sender as? Book else { return }
        detailVC.book = book
    }
}

// MARK: - Table view
extension HabitListViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        books.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "BookCell",
                                                       for: indexPath) as? BookCell else {
            return UITableViewCell()
        }
        cell.configure(with: books[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        performSegue(withIdentifier: "showDetail", sender: books[indexPath.row])
    }
}
