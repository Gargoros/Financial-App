//
//  AccountListViewModel.swift
//  Financial
//
//  Created by Mikhail Zhachko on 23/12/2026.
//

import Foundation
import CoreData
import Combine

final class AccountListViewModel: ObservableObject {
    
    func deleteAccount(_ account: Account) async throws {
        
        let context = CoreDataManager.shared.context
        let accountID = account.objectID
        
        try await context.perform {
            let currentAccount = try context.existingObject(with: accountID)
            context.delete(currentAccount)
            
            do {
                try CoreDataManager.shared.save()
            } catch {
                context.rollback()
                throw error
            }
        }
    }
}
