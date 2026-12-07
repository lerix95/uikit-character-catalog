//
//  NetworkManager.swift
//  CharacterCatalog
//
//  Created by Valeriy Protsenko on 15.02.2026.
//

import Foundation

protocol DataManagerProtocol: AnyObject {
    func fetchCharacters(status: CharacterStatus, completion: @escaping ([DataModel]) -> Void)
}

class NetworkManager: DataManagerProtocol {
    let url: String = "https://rickandmortyapi.com/api/character"
    func fetchCharacters(status: CharacterStatus, completion: @escaping ([DataModel]) -> Void) {
        var components = URLComponents(string: url)!
        components.queryItems = [URLQueryItem(name: "status", value: status.rawValue)]
        
        URLSession.shared.dataTask(with: components.url!) { (data, _, error) in
            guard let data = data else {
                print("Ошабика получения данных")
                return
            }
            do {
                let apiModel = try JSONDecoder().decode(APIModel.self, from: data)
                DispatchQueue.main.async {
                    completion(apiModel.results)
                }
            } catch {
                    print("Ошибка \(error)")
                    DispatchQueue.main.async { completion([]) }
                }
            }.resume()
        }
    }
