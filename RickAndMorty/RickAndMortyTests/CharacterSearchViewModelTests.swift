//
//  CharacterSearchViewModelTests.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//

import Combine
import XCTest
@testable import RickAndMorty

@MainActor
final class CharacterSearchViewModelTests: XCTestCase {

    // MARK: - Mocks
    final class SuccessServiceMock: CharacterServiceProtocol {
        func searchCharacters(name: String) async throws -> [Character] {
            [
                Character(
                    id: 1,
                    name: "Rick Sanchez",
                    status: .alive,
                    species: "Human",
                    type: "",
                    gender: .male,
                    origin: Location(
                        name: "Earth (C-137)",
                        url: "https://example.com"
                    ),
                    location: Location(
                        name: "Citadel of Ricks",
                        url: "https://example.com"
                    ),
                    image: URL(string: "https://example.com")!,
                    episode: [],
                    url: URL(string: "https://example.com")!,
                    created: "2017-11-04T18:48:46.250Z"
                )
            ]
        }
    }

    final class EmptyServiceMock: CharacterServiceProtocol {
        func searchCharacters(name: String) async throws -> [Character] {
            []
        }
    }

    final class FailureServiceMock: CharacterServiceProtocol {
        func searchCharacters(name: String) async throws -> [Character] {
            throw URLError(.badServerResponse)
        }
    }

    // MARK: - Tests

    func testSearchSuccessUpdatesCharactersAndState_() async {
        // Arrange
        let viewModel = CharacterSearchViewModel(service: SuccessServiceMock())
        
        let expectation = XCTestExpectation(description: "Search completes")
        
        let cancellable = viewModel.$state
            .sink { state in
                if state == .loaded {
                    expectation.fulfill()
                }
            }
        
        // Act
        viewModel.searchText = "Rick"
        
        // Assert
        await fulfillment(of: [expectation], timeout: 1)

        XCTAssertEqual(viewModel.characters.count, 1)
        XCTAssertEqual(viewModel.characters.first?.name, "Rick Sanchez")
        XCTAssertEqual(viewModel.state, .loaded)
        
        cancellable.cancel()
    }

    func testEmptySearchResultsSetsEmptyState() async {
        // Arrange
        let viewModel = CharacterSearchViewModel(service: EmptyServiceMock())
        
        let expectation = XCTestExpectation(description: "Search results empty")
        
        let cancellable = viewModel.$state
            .sink { state in
                if state == .empty {
                    expectation.fulfill()
                }
            }
        
        // Act
        viewModel.searchText = "Unknown"
        
        // Assert
        await fulfillment(of: [expectation], timeout: 1)
        
        XCTAssertTrue(viewModel.characters.isEmpty)
        XCTAssertEqual(viewModel.state, .empty)
        
        cancellable.cancel()

    }

    func testSearchFailureSetsErrorState() async {
        // Arrange
        let viewModel = CharacterSearchViewModel(service: FailureServiceMock())
        
        let expectation = XCTestExpectation(description: "Search results failure")
        
        let cancellable = viewModel.$state
            .sink { state in
                if state == .error {
                    expectation.fulfill()
                }
            }
        
        // Act
        viewModel.searchText = "Rick"
        
        // Assert
        await fulfillment(of: [expectation], timeout: 1)
    
        XCTAssertTrue(viewModel.characters.isEmpty)
        XCTAssertEqual(viewModel.state, .error)
        
        cancellable.cancel()
    }

    func testClearingSearchTextResetsState() async {
        // Arrange
        let viewModel = CharacterSearchViewModel(service: SuccessServiceMock())

        let firstExpectation = XCTestExpectation(description: "Search results loaded")
        
        let firstCancellable = viewModel.$state
            .sink { state in
                if state == .loaded {
                    firstExpectation.fulfill()
                }
            }
        
        // Act
        viewModel.searchText = "Rick"
        
        // Assert
        await fulfillment(of: [firstExpectation], timeout: 1)
        
        XCTAssertEqual(viewModel.characters.first?.name, "Rick Sanchez")
        XCTAssertEqual(viewModel.state, .loaded)
        
        firstCancellable.cancel()

        let secondExpectation = XCTestExpectation(description: "Search results cleared")
        
        // Act
        viewModel.searchText = ""
        
        let secondCancellable = viewModel.$state
            .sink { state in
                if state == .idle {
                    secondExpectation.fulfill()
                }
            }
        
        // Assert
        await fulfillment(of: [secondExpectation], timeout: 1)

        XCTAssertTrue(viewModel.characters.isEmpty)
        XCTAssertEqual(viewModel.state, .idle)
        
        secondCancellable.cancel()
    }
}
