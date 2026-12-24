//
//  BalanceMigrationService.swift
//  Financial
//
//  Created by Mikhail Zhachko on 24/12/2026.
//

import CoreData

enum BalanceMigrationError: LocalizedError {
    case invalidBalance
    
    var errorDescription: String? {
        String(localized: "Invalid balance during migration.")
    }
}

final class BalanceMigrationService {
    func migrateBalances(in context: NSManagedObjectContext) throws {
        do {
            let request = NSFetchRequest<Account>(entityName: "Account")
            request.predicate = NSPredicate(format: "balanceDecimal == nil")
            let accounts = try context.fetch(request)
            print("Accounts to migrate: \(accounts.count)")
            let locale = Locale(identifier: "en_US_POSIX")
            
            for account in accounts {
                guard account.balance.isFinite else {
                    throw BalanceMigrationError.invalidBalance
                }
                let value = NSDecimalNumber(
                    string: String(account.balance),
                    locale: locale
                )
                guard value != .notANumber else {
                    throw BalanceMigrationError.invalidBalance
                }
                account.balanceDecimal = value
                
            }
            if context.hasChanges {
                try context.save()
                print("Balance migration completed successfully")
            }
        } catch {
            context.rollback()
            throw error
        }
    }
}
