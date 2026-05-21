//
//  ArticleFetcher.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import Foundation

final class ArticleFetcher {
    private static let APIKey = "pub_1d66b510ab4444b6984d627a1811b3d2"
    static let newsUrl = URL(string: "https://newsdata.io/api/1/latest?language=hr&apikey=\(ArticleFetcher.APIKey)")
    
    
    static func fetchArticles() async throws -> [Article] {
        var urlRequest = URLRequest(url: newsUrl!)
        urlRequest.httpMethod = "GET"
        
        let (data, httpResponse) = try await URLSession.shared.data(for: urlRequest)
        
        guard let response = httpResponse as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard 200...299 ~= response.statusCode else {
            throw NetworkError.invalidStatusCode(response.statusCode)
        }
        
        let decoder = JSONDecoder()
        let result = try decoder.decode(ArticlesResponse.self, from: data)
        
        return result.results.map { mapArticleDTOToArticle($0) }
    }
    
    static func mapArticleDTOToArticle(_ articleDTO: ArticleDTO) -> Article {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        
        let publishDate: Date
        if let dateString = articleDTO.publishDate,
           let parsedDate = formatter.date(from: dateString) {
            publishDate = parsedDate
        } else {
            publishDate = Date()
        }
        
        
        return Article(
            //id: UUID(),
            id: articleDTO.articleId,
            title: articleDTO.title,
            description: articleDTO.description ?? "",
            content: articleDTO.description ?? "",
            photoUrl: articleDTO.imageUrl.flatMap { URL(string: $0) },
            publishTime: publishDate,
            author: articleDTO.author?.first,
            category: mapCategory(articleDTO.category?.first),
            ratingsArticle: []
        )
        
    }
    
    static func mapCategory(_ categoryString: String?) -> Category {
        switch categoryString?.lowercased() {
        case "sports":
            return .sport(nil)
        case "politics", "domestic", "world":
            return .politics(nil)
        case "entertainment":
            return .entertainment(nil)
        default:    
            return .lifestyle(nil)
        }
    }
    
}

enum NetworkError: Error {
    case invalidResponse
    case invalidStatusCode(Int)
}

struct ArticlesResponse: Decodable {
    let results: [ArticleDTO]
}

struct ArticleDTO: Codable {
    let articleId: String
    let title: String
    let description: String?
    let imageUrl: String?
    let publishDate: String?
    let author: [String]?
    let category: [String]?
    
    enum CodingKeys: String, CodingKey {
        case articleId = "article_id"
        case title
        case description
        case imageUrl = "image_url"
        case publishDate = "pubDate"
        case author = "creator"
        case category
    }
}
