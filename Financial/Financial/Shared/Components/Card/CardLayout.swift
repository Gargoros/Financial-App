//
//  CardLayout.swift
//  Financial
//
//  Created by Mikhail Zhachko on 25/12/2026.
//

import SwiftUI

struct CardLayout {
    
    let width: CGFloat
    
    private var scale: CGFloat {
        min(max(width / 301, 0.9), 1.4)
    }
    private func scaleFont(_ size: CGFloat, minSize: CGFloat, maxSize: CGFloat) -> Int {
        let scaledSize = size * (width / 301)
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
}

