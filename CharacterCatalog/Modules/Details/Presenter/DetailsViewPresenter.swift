//
//  DetailsViewPresenter.swift
//  CharacterCatalog
//
//  Created by Valeriy Protsenko on 15.02.2026.
//

import Foundation

protocol DetailsViewPresenterProtocol: AnyObject {
    var item: DataModel { get }
}

class DetailsViewPresenter: DetailsViewPresenterProtocol {
    var item: DataModel
    weak var view: DetailsViewControllerProtocol?
    
    init(item: DataModel, view: DetailsViewControllerProtocol? = nil) {
        self.item = item
        self.view = view
    }
    
}
