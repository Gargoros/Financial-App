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
    var balanceTitle: LocalizedStringKey {
        switch self {
        case .debit: "Available Balance"
        case .creditcard: "Credit Limit"
        }
    }
}
