//
//  AccountListView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI
import CoreData

struct AccountListView: View {
    
    @EnvironmentObject var accountsList: AccountListViewModel
    
    let accounts: FetchedResults<Account>
    @State private var showCreateAccount = false
    @State private var accountToDelete: Account?
    @State private var accountToCreateCard: Account?
    @State private var showDeleteAlert = false
    @State private var showError = false
    @State private var errorMessage = ""
    
    
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading) {
                List {
                    ForEach(accounts) { account in
                        HStack {
                            Spacer()
                            if account.hasCard {
                                NavigationLink {
                                    AccountHomeView()
                                        .environmentObject(account)
                                } label: {
                                    CardView(account: account)
                                }
                                .buttonStyle(PlainButtonStyle())
                            } else {
                                EmptyCardView() {
                                    accountToCreateCard = account
                                }
                            }
                            Spacer()
                        }
                        .padding()
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button(role: .destructive) {
                                accountToDelete = account
                                showDeleteAlert = true
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }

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
            .sheet(item: $accountToCreateCard) { account in
                CreateCardView()
                    .environmentObject(account)
            }
            .alert("Delete account", isPresented: $showDeleteAlert) {
                Button("Cancel", role: .cancel) {
                    accountToDelete = nil
                }
                Button("Delete", role: .destructive) {
                    deleteAccount()
                }
            } message: {
                Text("Are you sure you want to delete this account \(accountToDelete?.maskedAccountNumber ?? "")?")
            }
            .alert("Unable to delete account", isPresented: $showError) {
                Button("Ok", role: .cancel) {}
            } message: {
                Text(errorMessage)
            }
        }
    }
    private func deleteAccount() {
        guard let accountToDelete else { return }
        Task {
            defer {
                self.accountToDelete = nil
            }
            do {
                try await accountsList.deleteAccount(accountToDelete)
            } catch {
                errorMessage = error.localizedDescription
                showError = true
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
        .environmentObject(AccountListViewModel())
        .environmentObject(CreateCardViewModel())
}
