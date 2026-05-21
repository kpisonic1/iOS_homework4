//
//  WordFetcher.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import Foundation

final class WordFetcher {
    static let wordUrl = URL(string: "https://ios-vjestina.flabbergast.com/word")!
    
    static func fetchWord(token: String) async throws -> String {
        var urlRequest = URLRequest(url: wordUrl)
        urlRequest.httpMethod = "GET"
        urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        let (data, httpResponse) = try await URLSession.shared.data(for: urlRequest)
        
        guard let response = httpResponse as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard 200...299 ~= response.statusCode else {
            throw NetworkError.invalidStatusCode(response.statusCode)
        }
        
        let decoder = JSONDecoder()
        let result = try decoder.decode(WordResponse.self, from: data)
        
        return result.word.uppercased()
    }
    
}

struct WordResponse: Decodable {
    let word: String
}

