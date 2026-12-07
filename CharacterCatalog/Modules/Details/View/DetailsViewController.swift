//
//  DetailsViewController.swift
//  CharacterCatalog
//
//  Created by Valeriy Protsenko on 15.02.2026.
//

import UIKit
import SDWebImage

protocol DetailsViewControllerProtocol: AnyObject {}

class DetailsViewController: UIViewController, DetailsViewControllerProtocol {
    
    var presenter: DetailsViewPresenterProtocol!
    
    lazy var imageCharacter: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.isUserInteractionEnabled = true
        $0.backgroundColor = .lightGray
        $0.layer.cornerRadius = 16
        return $0
    }(UIImageView())
    
    lazy var nameCharacter: UILabel = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = .systemFont(ofSize: 24, weight: .bold)
        $0.textAlignment = .left
        $0.numberOfLines = 0
        return $0
    }(UILabel())
    
    lazy var statusCharacter: UILabel = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = .systemFont(ofSize: 16, weight: .semibold)
        $0.textColor = .gray
        $0.textAlignment = .left
        $0.numberOfLines = 0
        return $0
    }(UILabel())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.addSubview(imageCharacter)
        view.addSubview(nameCharacter)
        view.addSubview(statusCharacter)
        
        setupImage()
        nameCharacter.text = presenter.item.name
        statusCharacter.text = presenter.item.status
        createConstraints()
    }
    
    private func createConstraints() {
        NSLayoutConstraint.activate([
            imageCharacter.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            imageCharacter.heightAnchor.constraint(equalToConstant: 360),
            imageCharacter.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            imageCharacter.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            nameCharacter.topAnchor.constraint(equalTo: imageCharacter.bottomAnchor, constant: 16),
            nameCharacter.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            nameCharacter.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            statusCharacter.topAnchor.constraint(equalTo: nameCharacter.bottomAnchor, constant: 12),
            statusCharacter.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            statusCharacter.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
        ])
    }
    
    private func setupImage() {
        self.imageCharacter.sd_setImage(with: URL(string: presenter.item.image), placeholderImage: UIImage(systemName: "photo.fill"))
    }
}

