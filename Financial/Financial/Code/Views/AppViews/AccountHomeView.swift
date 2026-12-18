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
                    CardView(account: account)
                    Divider()
                    HomeSubmenuView()
                    AccountSummaryView()
                    
                }
            }
        }
    }
}

#Preview {
    AccountHomeView()
        .environmentObject(MockAccountPreviewService.creditAccount)

}
