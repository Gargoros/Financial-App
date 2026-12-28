//
//  AccountSummaryView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountSummaryView: View {
    
    @EnvironmentObject var account: Account
    @ScaledMetric(relativeTo: .body)
    private var summaryListHeight: CGFloat = 150
    
    var body: some View {
        Group {
            if account.isCreditCard {
                creditCard
            } else {
                debitCard
            }
        }
        .padding(.horizontal, 16)
    }
}

private extension AccountSummaryView {
    var creditCard: some View {
        VStack {
            VStack(spacing: 0) {
                HStack {
                    Text("ACCOUNT")
                        .customFont(.custom(.bold, 20))
                        .foregroundStyle(Color.finPrussianBlue)
                    Spacer()
                    Text(account.maskedAccountNumber)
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
                        .foregroundStyle(Color.finPrussianBlue)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 0) {
                    Text("Available Credit Limit")
                        .customFont(.custom(.medium, 12))
                        .foregroundStyle(Color.gray)
                    Text("$999,999")
                        .customFont(.custom(.bold, 20))
                        .foregroundStyle(Color.finPrussianBlue)
                }
            }
            .padding(.top, 10)

            ProgressView(value: 0.4)
                .tint(Color.finPrussianBlue)
                .scaleEffect(x: 1, y: 2)
                .padding(.bottom)

            Divider()

            List {
                summaryRow(title: "Last Bill Amount", value: "$ 2300")
                summaryRow(title: "Payment Due Date", value: "Feb 28, 2020")
                summaryRow(title: "Min. Amount Due Date", value: "$ 130")
            }
            .contentMargins(.top, 0)
            .background(Color.clear)
            .frame(height: summaryListHeight)
            .listSectionSpacing(10)
            .scrollContentBackground(.hidden)
        }
        .padding(.top, 10)
        .background(Color.finWhite)
    }
    var debitCard: some View {
        VStack {
            VStack(spacing: 0) {
                HStack {
                    Text("TRANSACTIONS")
                        .customFont(.custom(.bold, 20))
                        .padding(.bottom, 2)
                        .foregroundStyle(Color.finPrussianBlue)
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
        }
    }
    private func summaryRow(title: LocalizedStringKey, value: LocalizedStringKey) -> some View {
        HStack {
            Text(title)
                .customFont(.custom(.bold, 14))
                .foregroundStyle(Color.finPrussianBlue)
            Spacer()
            Text(value)
                .customFont(.custom(.medium, 14))
                .foregroundStyle(Color.gray)
        }
        .listRowBackground(Color.finWhite)
    }
}


#Preview("Credit Card") {
    AccountSummaryView()
        .environmentObject(MockAccountPreviewService.creditAccount)
}
#Preview("Debit Card") {
    AccountSummaryView()
        .environmentObject(MockAccountPreviewService.checkingAccount)
}
