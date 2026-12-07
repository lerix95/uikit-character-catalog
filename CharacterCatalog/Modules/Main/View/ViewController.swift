//
//  ViewController.swift
//  CharacterCatalog
//
//  Created by Valeriy Protsenko on 14.02.2026.
//

import UIKit

protocol ViewControllerProtocol: AnyObject {
    func updateUI()
}

final class ViewController: UIViewController, ViewControllerProtocol {
    
    var presenter: MainViewPresenterProtocol!
    
    lazy var collectionView: UICollectionView = {
        $0.collectionViewLayout = {
            let flow = UICollectionViewFlowLayout()
            flow.scrollDirection = .vertical
            flow.itemSize = CGSize(width: (view.frame.width - 30) / 2, height: 200)
            flow.minimumInteritemSpacing = 10
            flow.minimumLineSpacing = 10
            flow.sectionInset = .init(top: 10, left: 10, bottom: 10, right: 10)
            return flow
        }()
        
        $0.register(CharacterCell.self, forCellWithReuseIdentifier: CharacterCell.reuseID)
        $0.dataSource = self
        $0.delegate = self
        $0.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        return $0
    }(UICollectionView(frame: view.bounds, collectionViewLayout: UICollectionViewFlowLayout()))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.addSubview(collectionView)
        presenter.fetchPerson(status: .alive)
    }
    
    func updateUI() {
        self.collectionView.reloadData()
    }
    
}

extension ViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        presenter.characters.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CharacterCell.reuseID, for: indexPath) as! CharacterCell
        cell.setupCell(card: presenter.characters[indexPath.item])
        return cell
    }
    
}

extension ViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let detailsVC = Assembly.makeDetailsViewController(item: presenter.characters[indexPath.item])
        navigationController?.pushViewController(detailsVC, animated: true)
    }
}


//    lazy var collectionView: UICollectionView = {
//        let layout = $0.collectionViewLayout as? UICollectionViewFlowLayout
//        layout?.scrollDirection = .vertical
//        layout?.itemSize = CGSize(width: ((view.frame.width - 20) / 2) - 10, height: 200)
//        layout?.minimumInteritemSpacing = 10
//        layout?.minimumLineSpacing = 10
//        layout?.sectionInset = .init(top: 10, left: 10, bottom: 10, right: 10)
//
//        $0.register(CharacterCell.self, forCellWithReuseIdentifier: CharacterCell.reuseID)
//        $0.dataSource = self
//        $0.delegate = self
//        $0.autoresizingMask = [.flexibleHeight, .flexibleWidth]
//
//        return $0
//    }(UICollectionView(frame: view.frame, collectionViewLayout: UICollectionViewLayout()))
