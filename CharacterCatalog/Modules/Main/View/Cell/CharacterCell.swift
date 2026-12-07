//
//  CharacterCell.swift
//  CharacterCatalog
//
//  Created by Valeriy Protsenko on 15.02.2026.
//

import UIKit
import SDWebImage

final class CharacterCell: UICollectionViewCell {
    static let reuseID = "PersonCell"
    lazy var imageView: UIImageView = {
        $0.frame = bounds
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.isUserInteractionEnabled = true
        $0.backgroundColor = .lightGray
        $0.layer.cornerRadius = 16
        return $0
    }(UIImageView())
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(imageView)
    }
    
    func setupCell(card: DataModel) {
        self.imageView.sd_setImage(with: URL(string: card.image), placeholderImage: UIImage(systemName: "photo.fill"))
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
