//
//  LocalStorageArticles.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import Foundation

final class LocalStorageArticles {
    enum StorageKey: String {
        case readArticles
    }
    
    static func saveArticles(_ ids: Set<String>) throws {
        let encoder = JSONEncoder()
        let data = try encoder.encode(ids)
        
        UserDefaults.standard.set(data, forKey: StorageKey.readArticles.rawValue)
    }
    
    static func loadArticles() throws -> Set<String> {
        let data = UserDefaults.standard.data(forKey: StorageKey.readArticles.rawValue)
        let decoder = JSONDecoder()
        let result = try decoder.decode(Set<String>.self, from: data ?? Data())
        
        return result
    }
}
