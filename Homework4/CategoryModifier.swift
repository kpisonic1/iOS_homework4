//
//  CategoryModifier.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

public struct CategoryModifier: ViewModifier {
    let category: Category
    
    public func body(content: Content) -> some View {
         content
            .font(.caption)
            .fontWeight(.bold)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .fixedSize()
            .background(category.colorOfBackgrd)
            .foregroundColor(category.colorOfText)
            .clipShape(Capsule())
    }
}

extension View {
    func backgroundCapsule(_ category: Category) -> some View {
        self.modifier(CategoryModifier(category: category))
    }
}
