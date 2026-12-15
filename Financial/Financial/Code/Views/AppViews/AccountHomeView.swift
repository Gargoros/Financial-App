//
//  AccountHomeView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountHomeView: View {
    var body: some View {
        ZStack {
            Color.baseLightWhite
                .ignoresSafeArea()
            
            ScrollView {
                VStack {
                    HomeHeaderView()
                    CardView()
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
}
