//
//  ModuleCell.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 16.12.2026.
//

import UIKit

final class ModuleCell: UICollectionViewCell {
    @IBOutlet private weak var iconImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var captionLabel: UILabel!

    func configure(with module: HabitModule) {
        iconImageView.image = UIImage(systemName: module.symbolName)
        titleLabel.text = module.title
        captionLabel.text = "\(module.bookIDs.count) books"
    }
}
