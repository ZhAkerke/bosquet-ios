//
//  BookCell.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 16.12.2026.
//

import UIKit
import Kingfisher

final class BookCell: UITableViewCell {
    @IBOutlet private weak var coverImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var authorLabel: UILabel!

    func configure(with book: Book) {
        titleLabel.text = book.title
        authorLabel.text = book.authorName
        coverImageView.kf.setImage(with: book.coverURL,
                                   placeholder: UIImage(systemName: "photo"))
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        coverImageView.kf.cancelDownloadTask()
        coverImageView.image = nil             
    }
}
