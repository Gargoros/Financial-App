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
    
    static var shared = CoreDataManager()
    
    private init() {
        persistentContainer.viewContext.automaticallyMergesChangesFromParent = true
    }
    
    public var context: NSManagedObjectContext {
        get { return persistentContainer.viewContext }
    }
    var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "FinancialApp")
        container.loadPersistentStores { (storeDescription, error) in
            guard error == nil else {
                print(error?.localizedDescription as Any)
                return
            }
        }
        return container
    }()
    func save() {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch let error {
                print(error.localizedDescription)
            }
        }
    }
}
