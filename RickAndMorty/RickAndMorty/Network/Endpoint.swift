//
//  Endpoint.swift
//  RickAndMorty
//
//  Created by Angad Manchanda on 01/20/26.
//


import Foundation

protocol Endpoint {
    var scheme: String { get }
    var host: String { get }
    var path: String { get }
    var method: HTTPMethod { get }
    var params: [String: String?] { get }
    var headers: [String: String] { get }
}

extension Endpoint {
    var scheme: String { "https" }
    var host: String { "rickandmortyapi.com" }
    var method: HTTPMethod { .get }
    var params: [String: String?] { [:] }
    var headers: [String: String] { [:] }
}

extension Endpoint {
    func makeRequest() throws -> URLRequest {
        var components = URLComponents()
        components.scheme = scheme
        components.host = host
        components.path = path

        if !method.supportsBody, !params.isEmpty {
            components.queryItems = params.map {
                URLQueryItem(name: $0.key, value: $0.value)
            }
        }

        guard let url = components.url else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue

        // Encode params as JSON body for body-supported requests
        if method.supportsBody, !params.isEmpty {
            let bodyParams = params.compactMapValues { $0 }
            request.httpBody = try JSONSerialization.data(withJSONObject: bodyParams)
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        
        headers.forEach {
            request.setValue($0.value, forHTTPHeaderField: $0.key)
        }

        return request
    }
}
