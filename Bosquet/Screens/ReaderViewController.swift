//
//  ReaderViewController.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import UIKit

final class ReaderViewController: UIViewController {

    // MARK: - Set by the detail screen before this one appears
    var bookTitle = ""
    var textURL: URL?
    var startPage = 0
    var onPageChange: ((Int) -> Void)?

    // MARK: - Private state
    private let service: BookTextServicing = BookTextService()
    private var pages: [String] = []
    private var currentPage = 0
    private var fontSize: CGFloat = 18

    // MARK: - Outlets
    @IBOutlet private weak var textView: UITextView!
    @IBOutlet private weak var pageLabel: UILabel!
    @IBOutlet private weak var previousButton: UIButton!
    @IBOutlet private weak var nextButton: UIButton!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = bookTitle
        navigationItem.largeTitleDisplayMode = .never
        loadBook()
    }

    // MARK: - Loading
    private func loadBook() {
        guard let url = textURL else {
            render(.error("This book has no readable text."))
            return
        }
        render(.loading)
        service.fetchText(from: url) { [weak self] result in
            switch result {
            case .success(let text):
                let cleaned = TextPaginator.stripBoilerplate(text)
                let pages = TextPaginator.pages(from: cleaned)
                DispatchQueue.main.async { self?.finishLoading(pages) }
            case .failure(let error):
                DispatchQueue.main.async { self?.render(.error(error.localizedDescription)) }
            }
        }
    }

    private func finishLoading(_ pages: [String]) {
        guard !pages.isEmpty else {
            render(.empty)
            return
        }
        self.pages = pages
        currentPage = min(startPage, pages.count - 1)
        render(.loaded)
        showCurrentPage()
    }

    // MARK: - Showing a page
    private func showCurrentPage() {
        textView.text = pages[currentPage]
        textView.font = UIFont(name: "Georgia", size: fontSize) ?? UIFont.systemFont(ofSize: fontSize)
        textView.setContentOffset(.zero, animated: false)
        pageLabel.text = "Page \(currentPage + 1) of \(pages.count)"
        previousButton.isEnabled = currentPage > 0
        nextButton.isEnabled = currentPage < pages.count - 1
        onPageChange?(currentPage)
    }

    // MARK: - One function decides what the user sees
    private func render(_ state: ScreenState) {
        switch state {
        case .loading:
            activityIndicator.startAnimating()
            textView.isHidden = true
            previousButton.isEnabled = false
            nextButton.isEnabled = false
            pageLabel.text = "Opening book..."
        case .loaded:
            activityIndicator.stopAnimating()
            textView.isHidden = false
        case .empty:
            activityIndicator.stopAnimating()
            showRetryAlert(title: "Couldn't open this book",
                           message: "This book has no pages to show.") { [weak self] in
                self?.loadBook()
            }
        case .error(let message):
            activityIndicator.stopAnimating()
            textView.isHidden = true
            pageLabel.text = ""
            showRetryAlert(title: "Couldn't open this book", message: message) { [weak self] in
                self?.loadBook()
            }
        }
    }

    // MARK: - Actions
    @IBAction private func nextTapped(_ sender: UIButton) {
        guard currentPage < pages.count - 1 else { return }
        currentPage += 1
        showCurrentPage()
    }

    @IBAction private func previousTapped(_ sender: UIButton) {
        guard currentPage > 0 else { return }
        currentPage -= 1
        showCurrentPage()
    }

    @IBAction private func biggerTapped(_ sender: UIBarButtonItem) { changeFont(by: 2) }
    @IBAction private func smallerTapped(_ sender: UIBarButtonItem) { changeFont(by: -2) }

    private func changeFont(by step: CGFloat) {
        fontSize = min(max(fontSize + step, 14), 30)
        guard !pages.isEmpty else { return }
        showCurrentPage()
    }
}
