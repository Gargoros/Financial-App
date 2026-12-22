//
//  CreateAccountViewModel.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI
import Combine
import CoreData

enum AccountType: String {
    case debit = "Debit Card"
    case creditcard = "Credit Card"
}

enum CardType: String {
    case americanexpress
    case visa
    case mastercard
}

enum CreateAccountError: LocalizedError {
    case alreadySaving
    case invalidForm
    
    var errorDescription: String? {
        switch self {
        case .alreadySaving:
            return "Account creation is already in progress."
        case .invalidForm:
            return "Please fill in all required fields"
        }
    }
}

class CreateAccountViewModel: ObservableObject {
    @Published var firstName = ""
    @Published var lastName = ""
    @Published var limit = ""
    @Published var selectedAccountType = 0
    @Published var selectedCardType = 0
    @Published var selectedCardColorType = 0
    @Published var selectedCardColor: UIColor = .finEndeavourBlue
    @Published var displayExpDate = ""
    @Published var ccNumber = ""
    @Published var cvv = ""
    @Published var expDate = Date()
    @Published var creditLimit: Float = 0.0
    @Published private(set) var isSaving = false
    
    var selectorLogos = ["mc-logo-selector", "visa-logo-selector", "am-logo-selector"]
    var cardLogos = ["mc-logo-selector", "visa-logo", "am-logo"]
    var accountTypes: [String] = [AccountType.debit.rawValue, AccountType.creditcard.rawValue]
    var colors: [Color] = [.finEndeavourBlue, .finHokiBlue, .black, .red, .pink, .purple, .gray]
    var uiColors: [UIColor] = [.finEndeavourBlue, .finHokiBlue, .black, .red, .systemPink, .purple, .gray]
    var isCreditCard: Bool {
        accountTypes[selectedAccountType] == AccountType.creditcard.rawValue
    }
    var displayBalance: String {
        let balanceFormatter = NumberFormatter()
        balanceFormatter.usesGroupingSeparator = true
        balanceFormatter.numberStyle = .currency
        balanceFormatter.locale = Locale.current
        balanceFormatter.maximumFractionDigits = 0
        let balance = isCreditCard ? creditLimit : 0
        return balanceFormatter.string(from: NSNumber(value: balance)) ?? "0"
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
            currentCard.logo = self.cardLogos[self.selectedCardType]
            
            if self.isCreditCard {
                currentAccount.balance = self.creditLimit
            } else {
                currentAccount.balance = Float(self.createRandomBalance())
            }
            
            currentAccount.acctNumber = String(accountNo)
            currentAccount.firstName = self.firstName
            currentAccount.lastName = self.lastName
            currentAccount.dateCreated = Date()
            currentAccount.type = self.accountTypes[self.selectedAccountType]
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
    func hasAccouns() -> Bool {
        let request: NSFetchRequest<Account> = Account.fetchRequest()
        var accounts: [Account] = []
        
        do {
            for data in try CoreDataManager.shared.context.fetch(request) {
                accounts.append(data)
            }
            if accounts.count > 0 { return true }
            else { return false }
        } catch let error as NSError {
            fatalError("Unresolved error \(error), \(error.userInfo)")
        }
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
        expDate = generateCardExpiration(amount: 2)
        ccNumber = generateCCNumber()
        cvv = generateCVV()
    }
    func createRandomBalance() -> Int {
        return randomNumberWith(digits: 5)
    }
    func generateCCNumber() -> String {
        let result = randomNumberWith(digits: 4)
        let result2 = randomNumberWith(digits: 4)
        let result3 = randomNumberWith(digits: 4)
        let result4 = randomNumberWith(digits: 4)
        return "\(result) \(result2) \(result3) \(result4)"
    }
    func generateCVV() -> String {
        return "\(randomNumberWith(digits: 3))"
    }
    func generateCardExpiration(amount: Int) -> Date {
        let currentDate = getCurrentDate()
        var dateComponent = DateComponents()
        
        dateComponent.year = amount
        dateComponent.month = 1
        
        if let futureDate = Calendar.current.date(byAdding: dateComponent, to: currentDate) {
            let formatter = DateFormatter()
            formatter.dateFormat = "MM/yy"
            self.displayExpDate = formatter.string(from: futureDate)
            
            return futureDate
        }
        
        return currentDate
    }
    func getCurrentDate() -> Date {
        let calendar = Calendar.current
        let now = Date()
        var nowComponents = DateComponents()
        
        nowComponents.year = Calendar.current.component(.year, from: now)
        nowComponents.month = Calendar.current.component(.month, from: now)
        nowComponents.day = Calendar.current.component(.day, from: now)
        nowComponents.timeZone = NSTimeZone.local
        
        if let now = calendar.date(from: nowComponents) {
            return now
        }
        
        return now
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
        selectedCardColor = uiColors[selectedCardColorType]
        clearCreditLimit()
    }
    func formatCreditLimit() {
        guard !limit.isEmpty else {
            clearCreditLimit()
            return
        }
        let currencyFormatter = NumberFormatter()
        let acceptableNumbers: String = "0987654321"
        currencyFormatter.usesGroupingSeparator = true
        currencyFormatter.numberStyle = .currency
        currencyFormatter.locale = Locale.current
        currencyFormatter.maximumFractionDigits = 0
        
        if CharacterSet(charactersIn: acceptableNumbers).isSuperset(of: CharacterSet(charactersIn: limit)) {
            if let value = Float(limit) {
                if let priceString = currencyFormatter.string(from: NSNumber(value: value)) {
                    self.limit = priceString
                    self.creditLimit = value
                } else {
                    self.limit = "$0.00"
                    self.creditLimit = 0
                }
            }
        } else {
            print("Invalid String \(limit)")
        }
    }
}

