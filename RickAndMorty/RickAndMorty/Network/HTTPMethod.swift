//
//  HTTPMethod.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"

    var supportsBody: Bool {
        switch self {
        case .post, .put:
            return true
        default:
            return false
        }
    }
}
