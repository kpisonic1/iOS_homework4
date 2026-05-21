//
//  Homework4App.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

@main
struct Homework4App: App {
    @State private var authService = AuthService()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(authService)
        }
    }
}
