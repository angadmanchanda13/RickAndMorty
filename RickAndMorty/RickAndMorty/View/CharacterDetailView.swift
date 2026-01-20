//
//  CharacterDetailView.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//


import SwiftUI

struct CharacterDetailView: View {
    let character: Character

    var body: some View {
        ScrollView {
            AsyncImage(url: character.image) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .accessibilityLabel("\(character.name) image")
            
            VStack(alignment: .leading, spacing: 12) {
                Text(character.species)
                Text("Status: \(character.statusText)")
                    .foregroundColor(character.statusColor)
                
                Text("Origin: \(character.origin.name)")

                if !character.type.isEmpty {
                    Text("Type: \(character.type)")
                }

                Text("Created: \(character.formattedCreatedDate)")
                    .foregroundColor(.secondary)
            }
            .padding()
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
