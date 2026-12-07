//
//  MainViewPresenter.swift
//  CharacterCatalog
//
//  Created by Valeriy Protsenko on 15.02.2026.
//

import Foundation

protocol MainViewPresenterProtocol: AnyObject {
    func fetchPerson(status: CharacterStatus)
    var characters: [DataModel] { get }
}

final class MainViewPresenter: MainViewPresenterProtocol {
    var characters: [DataModel] = []
    private let network: DataManagerProtocol
    private weak var view: ViewControllerProtocol?
    
    init(network: DataManagerProtocol, view: ViewControllerProtocol?) {
        self.network = network
        self.view = view
    }
    
    func fetchPerson(status: CharacterStatus) {
        network.fetchCharacters(status: status) { [weak self] characters in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.characters = characters
                self.view?.updateUI()
            }
        }
    }
}
