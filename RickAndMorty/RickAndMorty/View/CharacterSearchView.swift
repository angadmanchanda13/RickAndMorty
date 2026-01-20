//
//  CharacterSearchView.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//


import SwiftUI

struct CharacterSearchView: View {
    @ObservedObject private var viewModel = CharacterSearchViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                switch viewModel.state {
                case .empty:
                    Text("No characters found")
                case .loaded:
                    List(viewModel.characters) { character in
                        NavigationLink {
                            CharacterDetailView(character: character)
                        } label: {
                            CharacterRowView(character: character)
                        }
                    }
                    .listStyle(.plain)

                case .error:
                    Text("There is nothing here")
                    
                case .idle, .loading:
                    EmptyView()
                }
            }
            .navigationTitle("Rick & Morty")
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Search characters"
            )
            .overlay {
                if viewModel.state == .loading {
                    ProgressView()
                        .controlSize(.extraLarge)
                }
            }
        }
    }
}
