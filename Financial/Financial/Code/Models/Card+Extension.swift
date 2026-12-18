//
//  Card+Extension.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

extension Card {
    public var cardExpDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/yy"
        return formatter.string(from: expirationDate ?? Date())
    }
    
    var cardColor: Color {
        Color(uiColor: UIColor(hexString: color ?? "#000000"))
    }
}
