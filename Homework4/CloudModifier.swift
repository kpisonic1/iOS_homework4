//
//  CloudModifier.swift
//  Homework4
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

struct CloudModifier: ViewModifier {
    var yOffset: CGFloat
    var opacity: CGFloat
    var grayscale: CGFloat
    
    func body(content: Content) -> some View {
        content
            .offset(y: yOffset)
            .opacity(opacity)
            .grayscale(grayscale)
    }
}

extension AnyTransition {
    static var cloudTransition: AnyTransition {
        .asymmetric(
            insertion: .modifier(
                active: CloudModifier(yOffset: -300, opacity: 0, grayscale: 0),
                identity: CloudModifier(yOffset: 0, opacity: 1, grayscale: 1)
            ),
            removal: .modifier(
                active: CloudModifier(yOffset: 300, opacity: 0, grayscale: 0),
                identity: CloudModifier(yOffset: 0, opacity: 1, grayscale: 1)
            )
        )
    }
}
