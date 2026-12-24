//
//  Date+Extension.swift
//  Financial
//
//  Created by Mikhail Zhachko on 23/12/2026.
//

import Foundation

extension Date {
    var cardExpiration: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/yy"
        return formatter.string(from: self)
    }
}
