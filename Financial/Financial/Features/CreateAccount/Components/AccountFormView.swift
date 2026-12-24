//
//  AccountFormView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountFormView: View {
    
    @EnvironmentObject var model: CreateAccountViewModel
        
    var body: some View {
        List {
            Section {
                FirstNameView()
                LastNameView()
                if model.isCreditCard {
                    CardLimitView()
                }
            }
            .padding(.horizontal)
            .listRowSeparator(.hidden)
            .listRowBackground(Color.finWhite)
            .listRowInsets(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
        }
        .listStyle(GroupedListStyle())
        .scrollContentBackground(.hidden)
        .scrollDisabled(true)
        .frame(height: model.isCreditCard ? 170 : 120)
        .background(Color.finWhite)
        .contentMargins(.vertical, 0, for: .scrollContent)
        
    }
}


#Preview {
    AccountFormView()
        .environmentObject(CreateAccountViewModel())
}
