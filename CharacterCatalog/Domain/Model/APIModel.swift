//
//  APIModel.swift
//  CharacterCatalog
//
//  Created by Valeriy Protsenko on 15.02.2026.
//

import Foundation

enum CharacterStatus: String {
    case alive, dead, unkmow
}

class APIModel: Codable {
    var results: [DataModel]
}

class DataModel: Codable {
    let id: Int
    let name: String
    let status: String
    let image: String
}
