//
//  ArticleCache.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import Foundation

final class ArticleCache {
    static var cacheFileUrl: URL {
        FileManager.default
            .urls(for: .cachesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("articles.json")
    }
    
    static func saveArticles(_ articles: [Article]) throws {
        let encoder = JSONEncoder()
        let data = try encoder.encode(articles)
        try data.write(to: cacheFileUrl)
    }
    
    static func loadArticles() throws -> [Article] {
        let data = try Data(contentsOf: cacheFileUrl)
        let decoder = JSONDecoder()
        return try decoder.decode([Article].self, from: data)
    }
    
    static func ifCacheExists() -> Bool {
        FileManager.default.fileExists(atPath: cacheFileUrl.path)
    }
}
