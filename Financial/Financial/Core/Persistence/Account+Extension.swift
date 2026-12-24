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
    var currency: Currency {
        guard let currencyCode, let currency = Currency(rawValue: currencyCode) else { return .usd}
        return currency
    }
    
    public var displayBalance: String {
        balance.formatted(.currency(code: currency.rawValue))
    }
    static var accountFetchRequest: NSFetchRequest<Account> {
        let request: NSFetchRequest<Account> = Account.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "dateCreated", ascending: true)]
        return request
    }
}
