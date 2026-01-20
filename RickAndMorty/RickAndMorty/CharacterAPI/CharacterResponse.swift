//
//  CharacterResponse.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//

import Foundation
import SwiftUI

struct CharacterResponse: Decodable {
    let results: [Character]
}

struct Character: Identifiable, Decodable {
    let id: Int
    let name: String
    let status: Status
    let species: String
    let type: String
    let gender: Gender
    let origin: Location
    let location: Location
    let image: URL
    let episode: [URL]
    let url: URL
    let created: String
    
    // MARK: - Computed Properties
    
    var formattedCreatedDate: String {
        let formatter = ISO8601DateFormatter()
        
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let date = formatter.date(from: created) {
            return Self.displayDate(date)
        }
        
        formatter.formatOptions = [.withInternetDateTime]
        if let date = formatter.date(from: created) {
            return Self.displayDate(date)
        }
        
        return created
    }
    
    private static func displayDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
    var episodeCount: Int {
        episode.count
    }
}

extension Character {
    var statusText: String {
        status.rawValue
    }

    var statusColor: Color {
        switch status {
        case .alive: return .green
        case .dead: return .red
        case .unknown: return .gray
        }
    }
}

struct Location: Decodable {
    let name: String
    let url: String
}

enum Status: String, Decodable {
    case alive = "Alive"
    case dead = "Dead"
    case unknown = "unknown"
}

enum Gender: String, Decodable {
    case female = "Female"
    case male = "Male"
    case genderless = "Genderless"
    case unknown = "unknown"
}

