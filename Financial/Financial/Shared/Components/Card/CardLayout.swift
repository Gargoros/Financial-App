//
//  CardLayout.swift
//  Financial
//
//  Created by Mikhail Zhachko on 25/12/2026.
//

import SwiftUI

struct CardLayout {
    
    let width: CGFloat
    static let baseWidth: CGFloat = 301
    static let baseHeight: CGFloat = 180
    static let maxWidth: CGFloat = 450
    static var aspectRatio: CGFloat {
        baseWidth / baseHeight
    }
    
    private var scale: CGFloat {
        min(max(width / Self.baseWidth, 0.9), 1.4)
    }
    private func scaleFont(_ size: CGFloat, minSize: CGFloat, maxSize: CGFloat) -> Int {
        let scaledSize = size * (width / Self.baseWidth)
        let limitedSize = min(max(scaledSize, minSize), maxSize)

        return Int(limitedSize.rounded())
    }
    var contentPadding: CGFloat {
        width * 0.05
    }
    var checkmarkSize: CGFloat {
        24 * scale
    }
    var logoWidth: CGFloat {
        62 * scale
    }
    //MARK: - CardView
    var balanceFontSize: Int {
        scaleFont(20, minSize: 12, maxSize: 24)
    }
    var cardNumberFontSize: Int {
        scaleFont(20, minSize: 12, maxSize: 24)
    }
    var balanceTitleFontSize: Int {
        scaleFont(12, minSize: 8, maxSize: 16)
    }
    var footerTitleFontSize: Int {
        scaleFont(11, minSize: 9, maxSize: 13)
    }
    var footerValueFontSize: Int {
        scaleFont(16, minSize: 12, maxSize: 21)
    }
    //MARK: - EmptyCardView
    var emptyCardIcon: CGFloat {
        45 * scale
    }
    var emptyCardSpacing: CGFloat {
        20 * scale
    }
    var emptyCardCornerRadius: CGFloat {
        16 * scale
    }
    var emptyCardTitleFontSize: Int {
        scaleFont(24, minSize: 18, maxSize: 28)
    }
}

