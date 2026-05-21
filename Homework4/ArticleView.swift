//
//  ArticleView.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI
import UIKit
import Kingfisher

struct ArticleView: View {
    let article: Article
    let markedRead: Bool

    var body: some View {
        HStack(spacing: 12) {
//            KFImage(article.photoUrl)
//                .placeholder {
//                    placeholderView
//                }
//                .resizable()
//                .frame(width: 120, height: 120)
//                .cornerRadius(5)
//            .frame(height: 120)
//            .clipped()
//            .cornerRadius(18)
            ZStack(alignment: .topLeading) {
                KFImage(article.photoUrl)
                    .placeholder {
                        placeholderView
                    }
                    .resizable()
                    .frame(width: 120, height: 120)
                    .clipped()
                    .cornerRadius(5)
                
                if !markedRead {
                    Text("NEW")
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(6)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                        .padding(6)
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    Text("\(article.category.name)  \(article.category.subcategoryName ?? "")")
                        .backgroundCapsule(article.category)

                    Spacer()
                }

                Text(article.title)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(article.category.colorOfTitle)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
                    .multilineTextAlignment(.leading)

                Text(article.description)
                    .font(.subheadline)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                Text(article.content)
                    .font(.footnote)
                    .lineLimit(3)
                    .multilineTextAlignment(.leading)

                
                resultBuilderString
                
            }
        }
        .background(Color(.systemBackground))
        .contextMenu {
            Button {
                UIPasteboard.general.string = article.title
            } label: {
                Label("Copy title", systemImage: "doc.on.doc")
            }
            
            ShareLink(item: "\(article.title)\n\n\(article.description)") {
                Label("Share", systemImage: "square.and.arrow.up")
            }
        } preview: {
            customPreview
        }
        
    }
    
    private var customPreview: some View {
            VStack(alignment: .leading, spacing: 12) {
                KFImage(article.photoUrl)
                    .placeholder {
                        placeholderView
                    }
                    .resizable()
                .frame(height: 180)
                .cornerRadius(8)

                Text(article.title)
                    .font(.headline)

                Text(article.content)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            .padding()
            .frame(maxWidth: 400)
        }
    
    @ViewBuilder
    private var resultBuilderString: some View {
        HStack(alignment: .top,spacing: 4) {
            Text("\(article.publishTime.formatted(date: .abbreviated, time: .omitted))")
            Text(" •  \(article.author ?? "Nepoznat")")
            Text(" •  \(article.avgRating, specifier: "%.2f")")
        }
        .font(.caption)
        .foregroundColor(.secondary)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var placeholderView: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.gray.opacity(0.2))

            Image(systemName: "photo")
                .font(.system(size: 40))
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    ScrollView {
        ArticleView(article: .mock1, markedRead: false)
            .padding()
    }
}


