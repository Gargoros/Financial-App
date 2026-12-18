//
//  CardView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CardView: View {
    
    let color: Color
    let balance: String
    let balanceTitle: String
    let logo: String
    let cardNumber: String
    let cardHolder: String
    let expirationDate: String
    let cvv: String
    
        
    var body: some View {
        ZStack {
            HStack(spacing: -116) {
                Image(.leftCard)
                    .renderingMode(.template)
                    .foregroundStyle(color)
                Image(.rightCard)
                    .renderingMode(.template)
                    .foregroundStyle(color)
                    .opacity(0.94)
            }
            VStack {
                HStack {
                    Image(.finCheckmark)
                    VStack(alignment: .leading, spacing: -6) {
                        Text(balance)
                            .customFont(.custom(.bold, 20))
                        Text(balanceTitle)
                            .customFont(.custom(.ultralight, 10))
                    }
                    Spacer()
                    Image(logo)
                }
                .padding(.horizontal, 20)
                HStack{
                    Text(cardNumber)
                        .customFont(.custom(.black, 20))
                    Spacer()
                }
                .customFont(.custom(.black, 17))
                .padding(.top, 15)
                .padding(.horizontal, 20)
                Spacer()
                HStack {
                    VStack(alignment: .leading) {
                        Text("CARD HOLDER")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.finRockBlue)
                        Text(cardHolder)
                            .customFont(.custom(.black, 16))
                    }
                    Spacer()
                    VStack(alignment: .leading) {
                        Text("EXPIRES")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.finRockBlue)
                        Text(expirationDate)
                            .customFont(.custom(.black, 16))
                    }
                    VStack(alignment: .leading) {
                        Text("CVV")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.finRockBlue)
                        Text(cvv)
                            .customFont(.custom(.black, 16))
                    }
                }
            }
            .frame(width: 280, height: 160)
            .padding(10)
            .foregroundStyle(Color.finWhite)
        }
    }
}

extension CardView {
    init(account: Account) {
        self.init(
            color: account.card?.cardColor ?? .black,
            balance: account.displayBalance,
            balanceTitle: account.type == AccountType.creditcard.rawValue ? "Credit Limit" : "Available Balance",
            logo: account.card?.logo ?? "visa-logo",
            cardNumber: "**** **** **** \(account.card?.number?.suffix(4) ?? "****")",
            cardHolder: "\(account.firstName ?? "") \(account.lastName ?? "")",
            expirationDate: account.card?.cardExpDate ?? "--/--",
            cvv: account.card?.cvv ?? "***"
        )
    }
}

#Preview {
    CardView(
        color: Color.red,
        balance: "123",
        balanceTitle: "Debit",
        logo: "visa-logo",
        cardNumber: "**** **** **** ****",
        cardHolder: "Mike Hill",
        expirationDate: "11/28",
        cvv: "835")
}
