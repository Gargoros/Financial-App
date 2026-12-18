//
//  FinancialApp.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

@main
struct FinancialApp: App {
    
    @StateObject private var model = CreateAccountViewModel()
    let manager = CoreDataManager.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(model)
                .environment(\.managedObjectContext, manager.context)
        }
    }
}
