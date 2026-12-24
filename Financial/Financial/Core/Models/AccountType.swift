//
//  AccountType.swift
//  Financial
//
//  Created by Mikhail Zhachko on 24/12/2026.
//

import SwiftUI

enum AccountType: String {
    case debit = "Debit Card"
    case creditcard = "Credit Card"
    
    var localizedTitle: LocalizedStringKey {
        switch self {
        case .debit:
            "Debit Card"
        case .creditcard:
            "Credit Card"
        }
    }
    var balanceTitle: String {
        switch self {
        case .debit:
            String(localized: "Available Balance")
        case .creditcard:
            String(localized: "Credit Limit")
        }
    }
}
