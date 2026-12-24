//
//  ContentView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI
import CoreData

struct ContentView: View {
    
    @FetchRequest(fetchRequest: Account.accountFetchRequest)
    private var accounts: FetchedResults<Account>
    
    var body: some View {
        if accounts.isEmpty {
            CreateAccountView()
        } else {
            AccountListView(accounts: accounts)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(CreateAccountViewModel())
        .environmentObject(AccountListViewModel())
        .environment(\.managedObjectContext, CoreDataManager.shared.context)
}
