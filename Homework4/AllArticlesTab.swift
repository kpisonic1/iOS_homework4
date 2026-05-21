//
//  AllArticlesTab.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

struct AllArticlesTab: View {
    //let articles = Article.mocks
    @Environment(AuthService.self) private var authService
    @Namespace private var namespace
    
    @State private var loadingState: LoadingState<[Article]> = .loading
    @State private var alreadyRead: Set<String> = [] //changed from Set<UUID> to Set<String>

    //keep the body as simple as possible and readable
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Articles")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Logout") {
                            authService.logout()
                        }
                    }
                }
                .task {
                    //loadArticles()
                    loadArticlesLocal() //added
                    await loadArticles()
                }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch loadingState {
        case .loading:
            //indicator of loading - progress view to add spinning circle 
            Text("Articles loading...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .failedLoading(let error):
            VStack {
                Text("Error happened")
                    .font(.headline)
                Text(error.localizedDescription)
                    .font(.subheadline)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .loaded(let articles):
            ScrollView {
                LazyVStack(spacing: 20) {
                    ForEach(articles) { article in
                        NavigationLink {
                            ArticleContent(article: article)
                                .navigationTransition(.zoom(sourceID: article.id, in: namespace))
                        } label: {
                            ArticleView(
                                article: article, markedRead: alreadyRead.contains(article.id)
                            )
                        }
                        .simultaneousGesture(TapGesture().onEnded { //changed so when you click on article, it's marked as read
                            markAsRead(article.id)
                        })
                    }
                }
                .padding()
            }
            .refreshable {
                await loadArticles() //added, additional task 1
            }
        }
    }
    
    private func loadArticles() async  {
        if ArticleCache.ifCacheExists() {
            do {
                let cached = try ArticleCache.loadArticles()
                loadingState = .loaded(cached)
            } catch {
                print("Error - failed to load cache")
            }
        }
        
        do {
            let articles = try await ArticleFetcher.fetchArticles()
            loadingState = .loaded(articles)
            try ArticleCache.saveArticles(articles)
        } catch {
            if case .loading = loadingState {
                loadingState = .failedLoading(error)
            }
            print("Error - failed to load articles")
        }
        
    }
    
    private func loadArticlesLocal() {
        do {
            alreadyRead = try LocalStorageArticles.loadArticles()
        } catch {
            print("Error - locally stored articles didn't load")
        }
        
    }
    
    private func markAsRead(_ id: String) {
        alreadyRead.insert(id)
        do {
            try LocalStorageArticles.saveArticles(alreadyRead)
            print("Saved articles: \(alreadyRead)")
        } catch {
            print("Error - articles are not saved")
        }
    }
}
