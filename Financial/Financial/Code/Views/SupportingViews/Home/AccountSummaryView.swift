//
//  AccountSummaryView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountSummaryView: View {
    
    private var type = "creditcard"
    
    init() {
        UITableView.appearance().tableFooterView = UIView()
        UITableView.appearance().backgroundColor = UIColor.clear
        
    }
    
    var body: some View {
        VStack {
            if type == "creditcard" {
//                creditCard
                ddebitcard
            } else {
                ddebitcard
            }
        }
        .padding(.horizontal, 10)
    }
}

private extension AccountSummaryView {
    var creditCard: some View {
        VStack {
            VStack {
                VStack(spacing: 0) {
                    HStack {
                        Text("ACCOUNT")
                            .customFont(.custom(.bold, 20))
                            .foregroundStyle(Color.basePrussianBlue)
                        Spacer()
                        Text("**** **** **** 2864")
                            .customFont(.custom(.medium, 15))
                            .foregroundStyle(Color.gray)
                    }
                    Divider()
                }
                HStack {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Credit Utilized")
                            .customFont(.custom(.medium, 12))
                            .foregroundStyle(Color.gray)
                        Text("$999,999")
                            .customFont(.custom(.bold, 20))
                            .foregroundStyle(Color.basePrussianBlue)
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 0) {
                        Text("Avaliable Credit Limit")
                            .customFont(.custom(.medium, 12))
                            .foregroundStyle(Color.gray)
                        Text("$999,999")
                            .customFont(.custom(.bold, 20))
                            .foregroundStyle(Color.basePrussianBlue)
                    }
                }
                .padding(.top, 10)
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color.baseMediumGray)
                        .cornerRadius(4.5)
                        .frame(minWidth: 0, maxWidth: .infinity)
                        .frame(height: 10)
                    Rectangle()
                        .fill(Color.basePrussianBlue)
                        .cornerRadius(4.5)
                        .frame(width: 120, height: 10)
                }
                .padding(.bottom)
            }
            .padding(.horizontal, 10)
            
            Divider()
            
            List {
                HStack {
                    Text("Last Bill Amount")
                        .customFont(.custom(.bold, 14))
                        .foregroundStyle(Color.basePrussianBlue)
                    Spacer()
                    Text("$ 2300")
                        .customFont(.custom(.medium, 14))
                        .foregroundStyle(Color.gray)
                }
                .listRowBackground(Color.baseWhite)
                HStack {
                    Text("Payment Due Date")
                        .customFont(.custom(.bold, 14))
                        .foregroundStyle(Color.basePrussianBlue)
                    Spacer()
                    Text("Fed 28, 2020")
                        .customFont(.custom(.medium, 14))
                        .foregroundStyle(Color.gray)
                }
                .listRowBackground(Color.baseWhite)
                HStack {
                    Text("Min. Amount Due Date")
                        .customFont(.custom(.bold, 14))
                        .foregroundStyle(Color.basePrussianBlue)
                    Spacer()
                    Text("$ 130")
                        .customFont(.custom(.medium, 14))
                        .foregroundStyle(Color.gray)
                }
                .listRowBackground(Color.baseWhite)
            }
            .contentMargins(.top, 0)
            .background(Color.clear)
            .frame(height: 180)
            .listSectionSpacing(10)
            .scrollContentBackground(.hidden)
        }
        .padding(.top, 10)
        .background(Color.baseWhite)
    }
    var ddebitcard: some View {
        VStack {
            VStack(spacing: 0) {
                HStack {
                    Text("TRANSACTIONS")
                        .customFont(.custom(.bold, 20))
                        .padding(.bottom, 2)
                        .foregroundStyle(Color.basePrussianBlue)
                    Spacer()
                }
                Divider()
                    .padding(.bottom, 10)
            }
            VStack {
                ForEach(0..<3) { _ in
                    TransactionItemView()
                }
            }
            .padding(.horizontal, 10)
        }
        .padding(.horizontal, 10)
    }
}


#Preview(traits: .fixedLayout(width: 310, height: 600)) {
    AccountSummaryView()
}
