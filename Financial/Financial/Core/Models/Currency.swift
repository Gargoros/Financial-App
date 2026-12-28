//
//  Currency.swift
//  Financial
//
//  Created by Mikhail Zhachko on 24/12/2026.
//

enum Currency: String, CaseIterable {
    case usd = "USD"
    case eur = "EUR"
    case gbp = "GBP"
    case pln = "PLN"
    case rub = "RUB"
    case byn = "BYN"
    case gel = "GEL"
    case jpy = "JPY"
    
    var symbol: String {
        switch self {
        case .usd: "$"
        case .eur: "€"
        case .gbp: "£"
        case .pln: "zł"
        case .rub: "₽"
        case .byn: "Br"
        case .gel: "₾"
        case .jpy: "¥"
        }
    }
    var displayName: String {
        "\(self.rawValue) (\(self.symbol))"
    }
    var fractionDigits: Int {
        switch self {
        case .jpy: return 0
        default: return 2
        }
    }
}
