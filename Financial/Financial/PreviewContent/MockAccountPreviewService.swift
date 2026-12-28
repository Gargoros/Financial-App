//
//  MockAccountPreviewService.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import Foundation
import CoreData

struct MockAccountPreviewService {
    
    static let moc = CoreDataManager.shared.context
    
    // Checking Account
    static var checkingAccount: Account = {
        let account = Account(context: moc)
        account.acctNumber = "12769"
        account.balanceDecimal = 94523.00
        account.currencyCode = Currency.usd.rawValue
        account.firstName = "Tod"
        account.lastName = "Goward"
        account.type = AccountType.debit.rawValue
        account.card = visaCard
        return account
    }()
    // Credit Account
    static var creditAccount: Account = {
        let account = Account(context: moc)
        account.acctNumber = "34107"
        account.balanceDecimal = 14433.00
        account.currencyCode = Currency.pln.rawValue
        account.firstName = "Tod"
        account.lastName = "Goward"
        account.type = AccountType.creditcard.rawValue
        account.card = amexCard
        return account
    }()
    
    static var accountWithoutCard: Account = {
        let account = Account(context: moc)
        account.acctNumber = "34107"
        account.balanceDecimal = 14433.00
        account.currencyCode = Currency.byn.rawValue
        account.firstName = "Tod"
        account.lastName = "Goward"
        account.type = AccountType.creditcard.rawValue
        account.card = nil
        return account
    }()
    // Visa Card
    static let visaCard: Card = {
        let card = Card(context: moc)
        card.color = "#000000"
        card.cvv = "913"
        card.dateCreated = Date()
        card.expirationDate = Date()
        card.logo = "visa-logo"
        card.number = "1234567890123456"
        
        return card
    }()
    // AMEX Card
    static let amexCard: Card = {
        let card = Card(context: moc)
        card.color = "#000000"
        card.cvv = "324"
        card.dateCreated = Date()
        card.expirationDate = Date()
        card.logo = "am-logo"
        card.number = "123456789012345"
        
        return card
    }()
}
