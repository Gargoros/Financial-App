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

final class CreateAccountViewModel: ObservableObject {
    
    private let cardService = CardService()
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
    @Published var creditLimit: Decimal = .zero
    @Published private(set) var debitBalance: Decimal = .zero
    @Published var selectedCurrency: Currency = .usd {
        didSet {
            guard oldValue != selectedCurrency else { return }
            handleCurrencyChange()
        }
    }
    @Published private(set) var isSaving = false
    private static let maxIntegerDigits = 9
    
    var displayExpDate: String {
        expDate.cardExpiration
    }
    var isCreditCard: Bool {
        CardConfiguration.accountTypes[selectedAccountType] == .creditcard
    }
    var selectedCardColor: UIColor  {
        CardConfiguration.uiColors[selectedCardColorType]
    }
    private var balance: Decimal {
        isCreditCard ? creditLimit : debitBalance
    }
    var displayBalance: String {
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
    
    private func parseCreditLimit(_ value: String) -> Decimal? {
        guard !value.isEmpty else { return .zero }
        let normalizedValue = value.replacingOccurrences(of: ",", with: ".")
        let components = normalizedValue.components(separatedBy: ".")
        let integerCount = components[0].count
        let fractionCount = components.count == 2 ? components[1].count : 0
        guard normalizedValue.allSatisfy({ "0123456789.".contains($0) }),
              components.count <= 2,
              integerCount > 0,
              integerCount <= Self.maxIntegerDigits,
              fractionCount <= selectedCurrency.fractionDigits,
              selectedCurrency.fractionDigits > 0 || components.count == 1,
              let amount = Decimal(
                string: normalizedValue,
                locale: Locale(identifier: "en_US_POSIX")
              ),
              amount.isFinite else {
            return nil
        }
        return amount
    }
    func updateCreditLimit(from value: String) {
        guard let amount = parseCreditLimit(value) else { return }
        limit = value
        creditLimit = amount
    }
    func updateCreditLimitCurrency() {
        guard !limit.isEmpty else { return }
        limit = creditLimit.formatted(.currency(code: selectedCurrency.rawValue))
    }
    private func handleCurrencyChange() {
        guard !limit.isEmpty else { return }
        let value = NSDecimalNumber(decimal: creditLimit).stringValue
        guard parseCreditLimit(value) != nil else {
            clearCreditLimit()
            return
        }
        updateCreditLimitCurrency()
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
        let data = CardCreationData(
            number: ccNumber,
            cvv: cvv,
            expirationDate: expDate,
            color: selectedCardColor.hexString,
            logo: CardConfiguration.cardLogos[selectedCardType]
        )
        try await context.perform {
            let currentAccount = Account(context: context)
            let accountNo = UUID().uuidString.suffix(6)
            let currentCard = self.cardService.createCard(from: data, in: context)
            currentAccount.balanceDecimal = NSDecimalNumber(decimal: self.balance)
            currentAccount.acctNumber = String(accountNo)
            currentAccount.firstName = self.firstName
            currentAccount.lastName = self.lastName
            currentAccount.dateCreated = Date()
            currentAccount.type = CardConfiguration.accountTypes[self.selectedAccountType].rawValue
            currentAccount.currencyCode = self.selectedCurrency.rawValue
            currentAccount.card = currentCard
            do {
                try context.save()
            } catch {
                context.rollback()
                throw error
            }
        }
        clear()
    }
}

extension CreateAccountViewModel {
    func initAccount() {
        clear()
        debitBalance = createRandomBalance()
        expDate = cardGenerator.generateExpirationDate(years: 2)
        ccNumber = cardGenerator.generateCardNumber()
        cvv = cardGenerator.generateCVV()
    }
    private func createRandomBalance() -> Decimal {
        return Decimal(Int.random(in: 10_000...99_999))
    }
    func unformatCreditLimit() {
        guard creditLimit > 0 else {
            limit = ""
            return
        }
        limit = NSDecimalNumber(decimal: creditLimit).stringValue
    }
    func clearCreditLimit() {
        limit = ""
        creditLimit = .zero
    }
    func clear() {
        firstName = ""
        lastName = ""
        cvv = ""
        selectedAccountType = 0
        selectedCardType = 0
        selectedCardColorType = 0
        selectedCurrency = .usd
        debitBalance = .zero
        clearCreditLimit()
    }
    func formatCreditLimit() {
        guard creditLimit > .zero else {
            clearCreditLimit()
            return
        }
        updateCreditLimitCurrency()
    }
}
