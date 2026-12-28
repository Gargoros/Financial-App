//
//  AccountHomeView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountHomeView: View {
    
    @EnvironmentObject var account: Account
    @EnvironmentObject var accountHome: AccountHomeViewModel
    
    @State private var showDeleteAlert = false
    @State private var accountToCreateCard: Account?
    @State private var showError = false
    @State private var errorMessage = ""
    
    var body: some View {
        ZStack {
            Color.finLightGray
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    HomeHeaderView()
                    Group {
                        if account.hasCard {
                            CardView(account: account)
                        } else {
                            EmptyCardView() {
                                accountToCreateCard = account
                            }
                        }
                    }
                    .frame(maxWidth: CardLayout.maxWidth)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)
                    Divider()
                        .padding(.horizontal, 16)
                    HomeSubmenuView()
                    AccountSummaryView()
                    
                }
                .padding(.bottom, 20)
            }
        }
        .sheet(item: $accountToCreateCard) { account in
            CreateCardView()
                .environmentObject(account)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if account.hasCard {
                    Menu {
                        Button(role: .destructive) {
                            showDeleteAlert = true
                        } label: {
                            Label("Delete card", systemImage: "trash")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
        }
        .alert("Delete card", isPresented: $showDeleteAlert) {
            Button("Cancel", role: .cancel) {}
            
            Button("Delete", role: .destructive) {
                deleteCard()
            }
        } message: {
            Text("Are you sure you want to delete this card?")
        }
        .alert("Unable to delete card", isPresented: $showError) {
            Button("Ok", role: .cancel) {}
        } message: {
            Text(errorMessage)
        }
    }
    private func deleteCard() {
        Task {
            do {
                try await accountHome.deleteCard(for: account)
            } catch {
                errorMessage = error.localizedDescription
                showError = true
            }
        }
    }
}

#Preview("Account with card") {
    AccountHomeView()
        .environmentObject(MockAccountPreviewService.creditAccount)
        .environmentObject(AccountHomeViewModel())
        .environmentObject(CreateCardViewModel())
    
}
#Preview("Account without card") {
    AccountHomeView()
        .environmentObject(MockAccountPreviewService.accountWithoutCard)
        .environmentObject(AccountHomeViewModel())
        .environmentObject(CreateCardViewModel())
    
}

#Preview("Credit Account") {
    NavigationStack {
        AccountHomeView()
            .environmentObject(MockAccountPreviewService.creditAccount)
            .environmentObject(AccountHomeViewModel())
            .environmentObject(CreateCardViewModel())
    }
    .environment(\.locale, Locale(identifier: "ru"))
}
