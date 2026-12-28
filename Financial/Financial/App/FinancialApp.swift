//
//  FinancialApp.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

@main
struct FinancialApp: App {
    
    @StateObject private var accounts = CreateAccountViewModel()
    @StateObject private var accountHome = AccountHomeViewModel()
    @StateObject private var accountsList = AccountListViewModel()
    @StateObject private var createCard = CreateCardViewModel()
    
    let manager = CoreDataManager.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(accounts)
                .environmentObject(accountsList)
                .environmentObject(accountHome)
                .environmentObject(createCard)
                .environment(\.managedObjectContext, manager.context)
        }
    }
}
