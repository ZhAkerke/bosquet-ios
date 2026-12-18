//
//  DayCell.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 18.12.2026.
//

import UIKit

final class DayCell: UICollectionViewCell {
    @IBOutlet private weak var numberLabel: UILabel!

    func configure(day: Int, state: DayState) {
        let sage = UIColor(named: "Sage") ?? .systemGreen
        let gold = UIColor(named: "Gold") ?? .systemYellow
        let forest = UIColor(named: "Forest") ?? .black

        switch state {
        case .done:
            numberLabel.text = "✓"
            numberLabel.textColor = .white
            contentView.backgroundColor = sage
        case .today:
            numberLabel.text = "\(day)"
            numberLabel.textColor = forest
            contentView.backgroundColor = gold
        case .upcoming:
            numberLabel.text = "\(day)"
            numberLabel.textColor = .white
            contentView.backgroundColor = sage.withAlphaComponent(0.3)
        }
    }
}
