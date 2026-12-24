//
//  CreateAccountViewModel.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI
import Combine
import CoreData


enum CreateAccountError: LocalizedError {
    case alreadySaving
    case invalidForm
    
    var errorDescription: String? {
        switch self {
        case .alreadySaving:
            return String(localized: "Account creation is already in progress.")
        case .invalidForm:
            return String(localized: "Please fill in all required fields")
        }
    }
}

class CreateAccountViewModel: ObservableObject {
    
    private let cardGenerator = CardGenerator()
    
    @Published var firstName = ""
    @Published var lastName = ""
    @Published var limit = ""
    @Published var selectedAccountType = 0
    @Published var selectedCardType = 0
    @Published var selectedCardColorType = 0
    @Published var ccNumber = ""
    @Published var cvv = ""
    @Published var expDate = Date()
    @Published var creditLimit: Float = 0.0
    @Published var selectedCurrency: Currency = .usd
    @Published private(set) var isSaving = false
    
    var displayExpDate: String {
        expDate.cardExpiration
    }
    var isCreditCard: Bool {
        CardConfiguration.accountTypes[selectedAccountType] == .creditcard
    }
    var selectedCardColor: UIColor  {
        CardConfiguration.uiColors[selectedCardColorType]
    }
    var displayBalance: String {
        let balance = isCreditCard ? creditLimit : 0
        return balance.formatted(.currency(code: selectedCurrency.rawValue))
    }
    var maskedCardNumber: String {
        ccNumber.maskedNumber
    }
    var isFormValid: Bool {
        guard !firstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return false }
        guard !lastName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return false }
        if isCreditCard {
            return creditLimit > 0
        }
        return true
    }
    var canSave: Bool {
        isFormValid && !isSaving
    }
    
    func updateCreditLimitCurrency() {
        guard !limit.isEmpty else { return }
        limit = creditLimit.formatted(.currency(code: selectedCurrency.rawValue))
    }
    func createAccount() async throws {
        guard !isSaving else {
            throw CreateAccountError.alreadySaving
        }
        guard isFormValid else {
            throw CreateAccountError.invalidForm
        }
        isSaving = true
        
        defer {
            isSaving = false
        }
        let context = CoreDataManager.shared.context
        
        try await context.perform {
            let currentAccount = Account(context: context)
            let accountNo = UUID().uuidString.suffix(6)
            let currentCard = Card(context: context)
            currentCard.expirationDate = self.expDate
            currentCard.number = self.ccNumber
            currentCard.cvv = self.cvv
            currentCard.id = String(accountNo)
            currentCard.dateCreated = Date()
            currentCard.color = self.selectedCardColor.hexString
            currentCard.logo = CardConfiguration.cardLogos[self.selectedCardType]
            
            if self.isCreditCard {
                currentAccount.balance = self.creditLimit
            } else {
                currentAccount.balance = Float(self.createRandomBalance())
            }
            
            currentAccount.acctNumber = String(accountNo)
            currentAccount.firstName = self.firstName
            currentAccount.lastName = self.lastName
            currentAccount.dateCreated = Date()
            currentAccount.type = CardConfiguration.accountTypes[self.selectedAccountType].rawValue
            currentAccount.currencyCode = self.selectedCurrency.rawValue
            currentAccount.card = currentCard
            
            do {
                try CoreDataManager.shared.save()
            } catch {
                context.rollback()
                throw error
            }
            
        }
        clear()
    }
    func fetchCard(with id: String) -> Card? {
        var card: Card?
        CoreDataManager.shared.context.perform {
            let request: NSFetchRequest<Card> = Card.fetchRequest()
            request.predicate = NSPredicate(format: "id = %@", id)
            request.fetchLimit = 1
            card = try? CoreDataManager.shared.context.fetch(request).first
        }
        return card
    }
    func fetchCards() -> [Card]? {
        var cards: [Card] = []
        CoreDataManager.shared.context.perform {
            let request: NSFetchRequest<Card> = Card.fetchRequest()
            if let items = try? CoreDataManager.shared.context.fetch(request) {
                for item in items {
                    cards.append(item)
                }
            }
        }
        return cards
    }
    func deleteCard(with id: String) {
        CoreDataManager.shared.context.perform {
            let request: NSFetchRequest<Card> = Card.fetchRequest()
            request.predicate = NSPredicate(format: "id = %@", id)
            request.fetchLimit = 1
            
            if let item = try? CoreDataManager.shared.context.fetch(request).first {
                CoreDataManager.shared.context.delete(item)
            }
        }
    }
    func deleteCards() {
        CoreDataManager.shared.context.perform {
            let request: NSFetchRequest<Card> = Card.fetchRequest()
            if let items = try? CoreDataManager.shared.context.fetch(request) {
                for item in items {
                    CoreDataManager.shared.context.delete(item)
                }
            }
        }
    }
}


extension CreateAccountViewModel {
    func initAccount() {
        clear()
        expDate = cardGenerator.generateExpirationDate(years: 2)
        ccNumber = cardGenerator.generateCardNumber()
        cvv = cardGenerator.generateCVV()
    }
    func createRandomBalance() -> Int {
        return randomNumberWith(digits: 5)
    }
    func unformatCreditLimit() {
        guard creditLimit > 0 else {
            limit = ""
            return
        }
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.usesGroupingSeparator = false
        formatter.maximumFractionDigits = 2
        limit = formatter.string(from: NSNumber(value: creditLimit)) ?? ""
    }
    func clearCreditLimit() {
        limit = ""
        creditLimit = 0
    }
    func clear() {
        firstName = ""
        lastName = ""
        cvv = ""
        selectedAccountType = 0
        selectedCardType = 0
        selectedCardColorType = 0
        selectedCurrency = .usd
        clearCreditLimit()
    }
    func formatCreditLimit() {
        guard !limit.isEmpty else {
            clearCreditLimit()
            return
        }
        guard limit.allSatisfy({ $0.isNumber }), let value = Float(limit), value.isFinite else {
            clearCreditLimit()
            return
        }
        creditLimit = value
        updateCreditLimitCurrency()
    }
}

