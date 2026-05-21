//
//  ContentView.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

struct ContentView: View {
    //observable class shared via environment
    @Environment(AuthService.self) private var authService
    @State private var selectedTab: Int = 0
    
    var body: some View {
        if authService.token != nil {
            TabView(selection: $selectedTab) {
                AllArticlesTab()
                    .tabItem {
                        Label("AllArticles", systemImage: "newspaper")
                    }
                    .tag(0)
                
                GamesTab()
                    .tabItem {
                        Label("Games", systemImage: "gamecontroller")
                    }
                    .tag(1)
                WeatherTab()
                    .tabItem {
                        Label("Weather", systemImage: "cloud.sun.fill")
                    }
                    .tag(2)
            }
        } else {
            LoginView()
        }
    }
}

#Preview {
    ContentView()
        .environment(AuthService())
}
