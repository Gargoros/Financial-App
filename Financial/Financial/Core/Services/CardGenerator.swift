//
//  CardGenerator.swift
//  Financial
//
//  Created by Mikhail Zhachko on 23/12/2026.
//

import Foundation

struct CardGenerator {
    func generateCardNumber() -> String {
        let numbers = (0..<4).map { _ in
            String(Int.random(in: 1000...9999))
        }
        return numbers.joined(separator: " ")
    }
    func generateCVV() -> String {
        return String(Int.random(in: 100...999))
    }
    func generateExpirationDate(years: Int = 3) -> Date {
        let validYears = max(years, 2)
        let date = Calendar.current.date(byAdding: .year, value: validYears, to: Date.now)
        return date ?? Date.now
    }
}
