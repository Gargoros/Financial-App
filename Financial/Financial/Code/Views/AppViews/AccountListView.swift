//
//  AccountListView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountListView: View {
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading) {
                List {
                    ForEach(0..<4) { account in
                        HStack {
                            Spacer()
                            NavigationLink(destination: AccountHomeView()) {
                                CardListRow()
                            }
                            .buttonStyle(PlainButtonStyle())
                            Spacer()
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Accounts")
        }
    }
}

#Preview {
    AccountListView()
}
