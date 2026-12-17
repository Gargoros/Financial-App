//
//  AccountFormView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountFormView: View {
    
    private let type = "creditcard"
    
    init() {
    }
    
    var body: some View {
        List {
            Section {
                FirstNameView()
                LastNameView()
                CardLimitView()
            }
            .listRowSeparator(.hidden)
            .listRowBackground(Color.finWhite)
            .listRowInsets(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
        }
        .listStyle(GroupedListStyle())
        .scrollContentBackground(.hidden)
        .background(Color.finWhite)
        .contentMargins(.vertical, 0, for: .scrollContent)
    }
}

extension AccountFormView {
    
}

#Preview {
    AccountFormView()
}
