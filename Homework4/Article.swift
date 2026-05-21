//
//  Article.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

struct Article: Identifiable, Codable {
    let id: String //changed from UUID to String
    let title: String
    let description: String
    let content: String
    let photoUrl: URL?
    let publishTime: Date
    let author: String?
    let category: Category
    
    private(set) var ratingsArticle: [Int]
    
    var avgRating: Double {
        guard !ratingsArticle.isEmpty else { return 0 }
        
        return Double(ratingsArticle.reduce(0, +)) / Double(ratingsArticle.count)
    }
    
    mutating func addRating(_ r: Int) {
        guard (1...5).contains(r) else { return }
        ratingsArticle.append(r)
    }
}

enum Category: Equatable {
    case sport(SportSubcategory?)
    case lifestyle(LifestyleSubcategory?)
    case politics(PoliticsSubcategory?)
    case entertainment(EntertainmentSubcategory?)
}

enum SportSubcategory: String, Equatable, Codable {
    case football = "Football"
    case basketball = "Basketball"
    case volleyball = "Volleyball"
}

enum LifestyleSubcategory: String, Equatable, Codable {
    case travel = "Travel"
    case cooking = "Cooking"
    case fashion = "Fashion"
    case home = "Home"
}

enum PoliticsSubcategory: String, Equatable, Codable {
    case internalPolitics = "Internal Politics"
    case foreignPolitics = "Foreign Politics"
}

enum EntertainmentSubcategory: String, Equatable, Codable {
    case movies = "Movies"
    case music = "Music"
}

extension Category {
    var name: String {
        switch self {
        case .sport:
            return "Sport"
        case .lifestyle:
            return "Lifestyle"
        case .politics:
            return "Politics"
        case .entertainment:
            return "Entertainment"
        }
    }
    
    var colorOfTitle: Color {
        switch self {
        case .sport:
            return .yellow
        case .lifestyle:
            return .pink
        case .politics:
            return .blue
        case .entertainment:
            return .green
        }
    }
    
    var colorOfBackgrd: Color {
        switch self {
        case .sport:
            return .yellow.opacity(0.15)
        case .lifestyle:
            return .pink.opacity(0.15)
        case .politics:
            return .blue.opacity(0.15)
        case .entertainment:
            return .green.opacity(0.15)
        }
    }
    
    var colorOfText: Color {
        switch self {
        case .sport:
            return .yellow
        case .lifestyle:
            return .pink
        case .politics:
            return .blue
        case .entertainment:
            return .green
        }
    }
    
    var subcategoryName: String? {
        switch self {
        case .sport(let subcategory):
            return subcategory?.rawValue
        case .lifestyle(let subcategory):
            return subcategory?.rawValue
        case .politics(let subcategory):
            return subcategory?.rawValue
        case .entertainment(let subcategory):
            return subcategory?.rawValue
        }
    }
}

extension Category: Codable {
    private enum CategoryType: String, Codable {
        case sport, lifestyle, politics, entertainment
    }
    
    private enum CategoryCodingKeys: String, CodingKey {
        case type, subcategory
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CategoryCodingKeys.self)
        
        switch self {
        case .sport(let sub):
            try container.encode(CategoryType.sport, forKey: .type)
            try container.encodeIfPresent(sub, forKey: .subcategory)
        case .lifestyle(let sub):
            try container.encode(CategoryType.lifestyle, forKey: .type)
            try container.encodeIfPresent(sub, forKey: .subcategory)
        case .politics(let sub):
            try container.encode(CategoryType.politics, forKey: .type)
            try container.encodeIfPresent(sub, forKey: .subcategory)
        case .entertainment(let sub):
            try container.encode(CategoryType.entertainment, forKey: .type)
            try container.encodeIfPresent(sub, forKey: .subcategory)
        }
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CategoryCodingKeys.self)
        let type = try container.decode(CategoryType.self, forKey: .type)
        
        switch type {
        case .sport:
            self = .sport(try container.decodeIfPresent(SportSubcategory.self, forKey: .subcategory))
        case .lifestyle:
            self = .lifestyle(try container.decodeIfPresent(LifestyleSubcategory.self, forKey: .subcategory))
        case .politics:
            self = .politics(try container.decodeIfPresent(PoliticsSubcategory.self, forKey: .subcategory))
        case .entertainment:
            self = .entertainment(try container.decodeIfPresent(EntertainmentSubcategory.self, forKey: .subcategory))
        }
    }
}

extension Article {
    static let mock1 = Article(
        //id: UUID(),
        id: "example1",
        title: "Hrvatska izgubila od reprezentacije Brazila",
        description: "Hrvatska poražena od Brazila, tri gola pala u ludoj završnici!",
        content: "Reprezentacija je izgubila u pripremnoj utakmici prije Svjetskog prvenstva",
        photoUrl: URL(string: "https://upload.wikimedia.org/wikipedia/commons/thumb/e/e9/ISL-HRV_%287%29.jpg/500px-ISL-HRV_%287%29.jpg")!,
        publishTime: Date(),
        author: "autor1",
        category: .sport(.football),
        ratingsArticle: [5, 4, 3, 3, 5]
    )

    static let mock2 = Article(
        //id: UUID(),
        id: "example2",
        title: "Dončić hitno napustio Ameriku. Neće zaigrati u play-offu?",
        description: "Liječenje u Europi za brži povratak",
        content: "Slovenska košarkaška zvijezda Luka Dončić (27) hitno je napustio SAD i otputovao u Europu zbog ozljede koja bi mogla ozbiljno ugroziti nade LA Lakersa o osvajanju NBA naslova.",
        photoUrl: URL(string: "https://ichef.bbci.co.uk/ace/standard/913/cpsprodpb/c6ca/live/cf83cf80-2fee-11f1-8003-7f3f6b828761.jpg")!,
        publishTime: Date().addingTimeInterval(-3600),
        author: "autor2",
        category: .sport(.basketball),
        ratingsArticle: [5, 5, 4, 5]
    )

    static let mock3 = Article(
        //id: UUID(),
        id: "example3",
        title: "Sedam predmeta koje ne biste trebali držati u dnevnom boravku (a često ih upravo ondje držimo)",
        description: "Za ugodniji život",
        content: "Dnevni boravak često je središte doma - mjesto opuštanja, druženja i svakodnevnog života.",
        photoUrl: URL(string: "https://cdn.media.amplience.net/i/boconcept/63d5801e-97b6-4490-a3c5-afd900805c82?locale=*&w=3020&fmt=auto&upscale=false&sm=c&qlt=75&h=3020&%24auto-poi%24=")!,
        publishTime: Date().addingTimeInterval(-7200),
        author: nil,
        category: .lifestyle(.home),
        ratingsArticle: [5, 4, 5, 4]
    )

    static let mock4 = Article(
        //id: UUID(),
        id: "example4",
        title: "Plenković o rastu cijena goriva, komentirao i Trumpove prijetnje",
        description: "Spomenuo i ustavne suce",
        content: "Predsjednik HDZ-a i premijer Andrej Plenković je nakon sjednice vrha stranke stao pred novinare te odgovorio što očeukje od aktualnog prijepodneva na sutrašnjoj sjednici sabora",
        photoUrl: URL(string: "https://www.sabor.hr/sites/default/files/uploads/inline-images/sabor-procelje-bitunjac%2B%281%29.jpg")!,
        publishTime: Date().addingTimeInterval(-10800),
        author: "autor4",
        category: .politics(.internalPolitics),
        ratingsArticle: [3, 4, 4, 5]
    )

    static let mock5 = Article(
        //id: UUID(),
        id: "example5",
        title: "Vance stigao u susjedstvo pa žestoko kritizirao Europsku Uniju",
        description: "Podržao Orbana",
        content: "Američki potpredsjednik JD Vance u utorak je kritizirao miješanje EU u mađarske izbore, unatoč tome što je sam otvoreno podržao premijera Viktora Orbana",
        photoUrl: URL(string: "https://ichef.bbci.co.uk/ace/standard/999/cpsprodpb/d5c7/live/8bd455a0-327f-11f1-b297-95b0a0a8331e.jpg")!,
        publishTime: Date().addingTimeInterval(-14400),
        author: nil,
        category: .politics(.foreignPolitics),
        ratingsArticle: [2, 3, 4]
    )

    static let mocks: [Article] = [
        .mock1,
        .mock2,
        .mock3,
        .mock4,
        .mock5
    ]
}
