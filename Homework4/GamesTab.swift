//
//  GamesTab.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

struct GamesTab: View {
    var body: some View {
        NavigationStack {
            GameView()
        }
    }
}

#Preview {
    GamesTab()
        .environment(AuthService())
}
