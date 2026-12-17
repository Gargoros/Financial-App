//
//  Card+Extension.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import Foundation

extension Card {
    public var cardExpDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/yy"
        return formatter.string(from: expirationDate ?? Date())
    }
}
