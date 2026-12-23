//
//  AccountHomeView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountHomeView: View {
    
    @EnvironmentObject var account: Account
    
    var body: some View {
        ZStack {
            Color.finLightGray
                .ignoresSafeArea()
            
            ScrollView {
                VStack {
                    HomeHeaderView(account: _account)
                    if account.hasCard {
                        CardView(account: account)
                    } else {
                        EmptyCardView() {
                            print("Create new card")
                        }
                    }
                    
                    Divider()
                    HomeSubmenuView()
                    AccountSummaryView()
                    
                }
            }
        }
    }
}

#Preview("Account with card") {
    AccountHomeView()
        .environmentObject(MockAccountPreviewService.creditAccount)

}
#Preview("Account without card") {
    AccountHomeView()
        .environmentObject(MockAccountPreviewService.accountWithoutCard)

}
