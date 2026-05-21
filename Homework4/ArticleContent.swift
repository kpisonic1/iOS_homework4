//
//  ArticleContent.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI
import Kingfisher

struct ArticleContent: View {
    let article: Article
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                KFImage(article.photoUrl)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 400)
                    .cornerRadius(8)
                
                HStack(spacing: 8) {
                    Text("\(article.category.name)  \(article.category.subcategoryName ?? "")")
                        .backgroundCapsule(article.category)

                    Spacer()
                }
                
                Text(article.title)
                    .font(.title3)
                    .fontWeight(.bold)
                    .minimumScaleFactor(0.85)
                    .multilineTextAlignment(.leading)
                
                Text("\(article.author ?? "Nepoznat")  \(article.publishTime.formatted(date: .long, time: .omitted))")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                Text(article.content)
                    .font(.body)
                
                
            }
            .padding()
        }
        //.navigationTitle("Article")
        //.navigationBarTitleDisplayMode(.inline)
        .toolbarVisibility(.hidden, for: .tabBar)
    }
}

#Preview {
    ArticleContent(article: .mock1)
}

