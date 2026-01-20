//
//  CharacterEndpoint.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//


import Foundation

enum CharacterEndpoint: Endpoint {
    case search(name: String)

    var path: String {
        "/api/character/"
    }

    var params: [String: String?] {
        switch self {
        case .search(let name):
            return [
                "name": name
            ]
        }
    }
}
