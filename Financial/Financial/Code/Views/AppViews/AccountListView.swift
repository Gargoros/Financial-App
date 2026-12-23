//
//  AccountListView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI
import CoreData

struct AccountListView: View {
    
//    @FetchRequest(fetchRequest: Account.accountFetchRequest)
//    private var accounts: FetchedResults<Account>
    let accounts: FetchedResults<Account>
    @State private var showCreateAccount = false
    
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading) {
                List {
                    ForEach(accounts) { account in
                        HStack {
                            Spacer()
                            NavigationLink {
                                AccountHomeView()
                                    .environmentObject(account)
                            } label: {
                                CardView(account: account)
                            }
                            .buttonStyle(PlainButtonStyle())
                            Spacer()
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Accounts")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showCreateAccount.toggle()
                    } label: {
                        Image(systemName: "plus")
                    }

                }
            }
            .sheet(isPresented: $showCreateAccount) {
                CreateAccountView()
            }
        }
    }
}

#Preview {
    @Previewable @FetchRequest(
        fetchRequest: Account.accountFetchRequest
    ) var accounts: FetchedResults<Account>

    AccountListView(accounts: accounts)
        .environmentObject(CreateAccountViewModel())
}
