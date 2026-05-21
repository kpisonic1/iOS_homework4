//
//  AuthService.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import Foundation

@Observable
final class AuthService {
    var token: String? = nil
    var username: String? = nil
    
    init() {
        self.token = Keychain.loadTokenFromKeychain()
        self.username = Keychain.loadUsernameFromKeychain()
    }
    
    func login(username: String, password: String) async throws {
        let url = URL(string: "https://ios-vjestina.flabbergast.com/login")!
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.httpBody = try JSONEncoder().encode(LoginRequest(username: username, password: password))
        
        let (data, httpResponse) = try await URLSession.shared.data(for: urlRequest)
        
        guard let response = httpResponse as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard 200...299 ~= response.statusCode else {
            throw NetworkError.invalidStatusCode(response.statusCode)
        }
        
        let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
        self.token = decoded.token
        self.username = decoded.username
        
        Keychain.saveTokenToKeychain(decoded.token)
        Keychain.saveUsernameToKeychain(decoded.username)
    }
    
    func logout() {
        token = nil
        username = nil
        
        Keychain.deleteTokenFromKeychain()
    }
}

struct LoginRequest: Encodable {
    let username: String
    let password: String
}

struct LoginResponse: Decodable {
    let token: String
    let username: String
}
