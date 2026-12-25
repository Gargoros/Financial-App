//
//  ScaledFont.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct ScaledFont: ViewModifier {
    let name: String
    let size: CGFloat
    
    func body(content: Content) -> some View {
        content.font(.custom(name, size: size))
    }
}
struct TextShadow: ViewModifier {
    func body(content: Content) -> some View {
        content.shadow(color: .black.opacity(0.2), radius: 1, x: 0, y: 1)
    }
}


extension View {
    func textShadow() -> some View {
        modifier(TextShadow())
    }
    func customFont(_ font: CustomTextStyle) -> some View {
        return self.modifier(ScaledFont(name: font.name.rawValue, size: CGFloat(font.size)))
    }
}

enum CustomFont: String {
    case bold = "AvenirNextCondensed-Bold"
    case demibold = "AvenirNextCondensed-DemiBold"
    case medium = "AvenirNextCondensed-Medium"
    case ultralight = "AvenirNextCondensed-UltraLight"
    case heavy = "AvenirNextCondensed-Heavy"
    case regular = "AvenirNextCondensed-Regular"
    case black = "Avenir-Black"
}

