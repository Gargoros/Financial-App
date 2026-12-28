//
//  AccountHomeViewModel.swift
//  Financial
//
//  Created by Mikhail Zhachko on 28/12/2026.
//

import Foundation
import CoreData
import Combine

final class AccountHomeViewModel: ObservableObject {
    
    private let cardService = CardService()
    
    func deleteCard(for account: Account) async throws {
        let context = CoreDataManager.shared.context
        guard let cardID = account.card?.id else { return }
        do {
            try await cardService.deleteCard(with: cardID, in: context)
            try CoreDataManager.shared.save()
        } catch {
            context.rollback()
            throw error
        }

    }
}
