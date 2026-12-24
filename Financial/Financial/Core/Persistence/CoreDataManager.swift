//
//  CoreDataManager.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import Foundation
import CoreData
import Combine

class CoreDataManager: ObservableObject {
    
    static let shared = CoreDataManager()
    let persistentContainer: NSPersistentContainer
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "FinancialApp")
        persistentContainer.viewContext.automaticallyMergesChangesFromParent = true
        persistentContainer.loadPersistentStores { [weak self] _, error in
            if let error {
                print(error.localizedDescription)
                return
            }
            self?.runBalanceMigration()
        }
    }
    
    public var context: NSManagedObjectContext {
        persistentContainer.viewContext
    }
    func save() throws {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            try context.save()
        }
    }
    private func runBalanceMigration() {
        let backgroundContext = persistentContainer.newBackgroundContext()
        backgroundContext.perform {
            do {
                let service = BalanceMigrationService()
                try service.migrateBalances(in: backgroundContext)
            } catch {
                print(error.localizedDescription)
            }
        }
    }
}
