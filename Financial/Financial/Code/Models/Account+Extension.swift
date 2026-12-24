//
//  Account+Extension.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import Foundation
import CoreData

extension Account {
    
    public var accountCard: Card {
        card ?? Card()
    }
    public var fullName: String {
        let name = "\(firstName ?? "") \(lastName ?? "")"
        return name.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    public var isCreditCard: Bool {
        type == AccountType.creditcard.rawValue
    }
    public var balanceTitle: String {
        guard let type, let accountType = AccountType(rawValue: type) else {
            return AccountType.debit.balanceTitle
        }
        return accountType.balanceTitle
    }
    public var maskedAccountNumber: String {
        (acctNumber ?? "").maskedNumber
    }
    public var hasCard: Bool {
        card != nil
    }
    
    public var displayBalance: String {
        let currencyFormatter = NumberFormatter()
        currencyFormatter.usesGroupingSeparator = true
        currencyFormatter.numberStyle = .currency
        currencyFormatter.locale = Locale.current
        currencyFormatter.maximumFractionDigits = 0
        if let priceString = currencyFormatter.string(from: NSNumber(value: self.balance)) {
            return priceString
        } else {
            return "$0.00"
        }
    }
    static var accountFetchRequest: NSFetchRequest<Account> {
        let request: NSFetchRequest<Account> = Account.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "dateCreated", ascending: true)]
        return request
    }
}
