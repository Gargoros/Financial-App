//
//  HomeHeaderView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct HomeHeaderView: View {
    
    @EnvironmentObject var account: Account
    
    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: -8) {
                Text("Hi, \(account.firstName ?? "") \(account.lastName ?? "")")
                    .customFont(.custom(.bold, 24))
                Text("Welcome to your favorite app.")
                    .customFont(.custom(.demibold, 16))
            }
            .foregroundStyle(Color.finPrussianBlue)
            Spacer()
            Image(.avatar)
        }
        .padding(.horizontal, 20)
    }
}

#Preview(traits: .fixedLayout(width: 600, height: 80)) {
    HomeHeaderView()
        .environmentObject(MockAccountPreviewService.creditAccount)
}
