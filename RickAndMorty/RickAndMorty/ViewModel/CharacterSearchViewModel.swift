//
//  CharacterSearchViewModel.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//

import Combine
import Foundation

enum LoadingState {
    case idle
    case loading
    case loaded
    case empty
    case error
}

@MainActor
final class CharacterSearchViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var characters: [Character] = []
    @Published var state: LoadingState = .idle
    
    private let service: CharacterServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    private var searchTask: Task<Void, Never>?
    
    init(service: CharacterServiceProtocol = CharacterService()) {
        self.service = service
        setupSearch()
    }

    private func setupSearch() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] text in
                self?.searchTask?.cancel()
                self?.searchTask = Task {
                    await self?.search(text)
                }
            }
            .store(in: &cancellables)
    }

    private func search(_ query: String) async {
        guard !query.isEmpty else {
            characters = []
            state = .idle
            return
        }

        state = .loading
        
        do {
            characters = try await service.searchCharacters(name: query)
            state = characters.isEmpty ? .empty : .loaded
        } catch {
            characters = []
            state = .error
        }
    }
}
