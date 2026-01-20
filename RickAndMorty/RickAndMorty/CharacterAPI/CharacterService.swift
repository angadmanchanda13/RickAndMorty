//
//  CharacterServicing.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//


import Foundation

protocol CharacterServiceProtocol {
    func searchCharacters(name: String) async throws -> [Character]
}

final class CharacterService: CharacterServiceProtocol {
    private let client: APIClientProtocol

    init(client: APIClientProtocol = APIClient()) {
        self.client = client
    }

    func searchCharacters(name: String) async throws -> [Character] {
        let response: CharacterResponse =
            try await client.request(
                CharacterEndpoint.search(name: name)
            )
        return response.results
    }
}
