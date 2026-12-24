//
//  CreateCardViewModel.swift
//  Financial
//
//  Created by Mikhail Zhachko on 23/12/2026.
//

import SwiftUI
import CoreData
import Combine

enum CreateCardError: LocalizedError {
    case alreadySaving
    case cardAlreadyExists
    case accountNotFound
    
    var errorDescription: String? {
        switch self {
        case .alreadySaving:
            String(localized: "Card creation is already in progress.")
        case .cardAlreadyExists:
            String(localized: "This account already has a card.")
        case .accountNotFound:
            String(localized: "Account not found.")
        }
    }
}

final class CreateCardViewModel: ObservableObject {
    
    private let cardGenerator = CardGenerator()
    @Published var selectedCardType: Int = 0
    @Published var selectedCardColorType: Int = 0
    @Published var ccNumber: String = ""
    @Published var cvv: String = ""
    @Published var expDate: Date = Date.now
    @Published private(set) var isSaving: Bool = false
    
    var selectedCardColor: UIColor {
        return CardConfiguration.uiColors[selectedCardColorType]
    }
    var maskedCardNumber: String {
        return ccNumber.maskedNumber
    }
    var displayExpDate: String {
        return expDate.cardExpiration
    }
    
    func generateCard() {
        selectedCardType = 0
        selectedCardColorType = 0
        
        ccNumber = cardGenerator.generateCardNumber()
        cvv = cardGenerator.generateCVV()
        expDate = cardGenerator.generateExpirationDate(years: 2)
    }
    
    func createCard(for account: Account) async throws {
        guard !isSaving else {
            throw CreateCardError.alreadySaving
        }
        isSaving = true
        defer {
            isSaving = false
        }
        let context = CoreDataManager.shared.context
        let accountID = account.objectID
        
        try await context.perform {
            guard let currentAccount = try context.existingObject(with: accountID) as? Account else {
                throw CreateCardError.accountNotFound
            }
            guard !currentAccount.hasCard else {
                throw CreateCardError.cardAlreadyExists
            }
            let currentCard = Card(context: context)
            currentCard.expirationDate = self.expDate
            currentCard.number = self.ccNumber
            currentCard.cvv = self.cvv
            currentCard.id = UUID().uuidString
            currentCard.dateCreated = Date()
            currentCard.color = self.selectedCardColor.hexString
            currentCard.logo = CardConfiguration.cardLogos[self.selectedCardType]
            currentAccount.card = currentCard
            
            do {
                try CoreDataManager.shared.save()
            } catch {
                context.rollback()
                throw error
            }
        }
    }
    
}
