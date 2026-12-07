//
//  Assembly.swift
//  CharacterCatalog
//
//  Created by Valeriy Protsenko on 15.02.2026.
//

import UIKit

class Assembly {
    static func makeMainViewController() -> UIViewController {
        let vc = ViewController()
        let network = NetworkManager()
        let presenter = MainViewPresenter(network: network, view: vc)
        vc.presenter = presenter
        return vc
    }
    
    static func makeDetailsViewController(item: DataModel) -> UIViewController {
        let vc = DetailsViewController()
        let presenter = DetailsViewPresenter(item: item, view: vc)
        vc.presenter = presenter
        return vc
    }
}
