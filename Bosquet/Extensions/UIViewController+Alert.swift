//
//  UIViewController+Alert.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 18.12.2026.
//

import UIKit

extension UIViewController {

    func showRetryAlert(title: String, message: String, retry: @escaping () -> Void) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in retry() })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
}
