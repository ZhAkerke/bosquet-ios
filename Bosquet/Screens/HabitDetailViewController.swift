//
//  HabitDetailViewController.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import UIKit

final class HabitDetailViewController: UIViewController {

    var book: Book?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = book?.title
    }
}
