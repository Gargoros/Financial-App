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
    let balanceTitle: LocalizedStringKey
    let logo: String
    let cardNumber: String
    let cardHolder: String
    let expirationDate: String
    let cvv: String
    
    var body: some View {
        CardBackgroundView(color: color)
            .overlay {
                GeometryReader { geo in
                    let currentLayout = CardLayout(width: geo.size.width)
                    VStack(spacing: 0) {
                        header(currentLayout)
                            .padding(.horizontal, currentLayout.contentPadding)
                        Spacer(minLength: 0)
                        cardNumberBody(currentLayout)
                            .padding(.horizontal, currentLayout.contentPadding)
                        Spacer(minLength: 0)
                        footer(currentLayout)
                    }
                    .textShadow()
                    .padding(currentLayout.contentPadding)
                    .foregroundStyle(Color.finWhite)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                }
            }
    }
    
    private func header(_ layout: CardLayout) -> some View {
        HStack {
            Image(.finCheckmark)
                .resizable()
                .scaledToFit()
                .frame(width: layout.checkmarkSize, height: layout.checkmarkSize)
            VStack(alignment: .leading, spacing: -6) {
                Text(balance)
                    .customFont(.custom(.bold, layout.balanceFontSize))
                Text(balanceTitle)
                    .customFont(.custom(.ultralight, layout.balanceTitleFontSize))
            }
            Spacer()
            Image(logo)
                .resizable()
                .scaledToFit()
                .frame(width: layout.logoWidth)
        }
    }
    private func cardNumberBody(_ layout: CardLayout) -> some View {
        HStack{
            Text(cardNumber)
                .customFont(.custom(.black, layout.cardNumberFontSize))
            Spacer()
        }
    }
    private func footer(_ layout: CardLayout) -> some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading) {
                Text("CARD HOLDER")
                    .customFont(.custom(.bold, layout.footerTitleFontSize))
                    .foregroundStyle(Color.finRockBlue)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                Text(cardHolder)
                    .customFont(.custom(.black, layout.footerValueFontSize))
                    .lineLimit(2)
                    .minimumScaleFactor(0.5)
                    .truncationMode(.tail)
            }
            Spacer()
            VStack(alignment: .leading) {
                Text("EXPIRES")
                    .customFont(.custom(.bold, layout.footerTitleFontSize))
                    .foregroundStyle(Color.finRockBlue)
                Text(expirationDate)
                    .customFont(.custom(.black, layout.footerValueFontSize))
            }
            VStack(alignment: .leading) {
                Text("CVV")
                    .customFont(.custom(.bold, layout.footerTitleFontSize))
                    .foregroundStyle(Color.finRockBlue)
                Text(cvv)
                    .customFont(.custom(.black, layout.footerValueFontSize))
            }
        }
    }
}

extension CardView {
    init(account: Account) {
        self.init(
            color: account.card?.cardColor ?? .black,
            balance: account.displayBalance,
            balanceTitle: account.balanceTitle,
            logo: account.card?.logo ?? "visa-logo",
            cardNumber: (account.card?.number ?? "").maskedNumber,
            cardHolder: account.fullName,
            expirationDate: account.card?.cardExpDate ?? "--/--",
            cvv: account.card?.cvv ?? "***"
        )
    }
}

#Preview("Card stress test") {
    ScrollView {
        VStack(spacing: 20) {
            ForEach([260, 300, 350, 400], id: \.self) { width in
                ForEach(CardConfiguration.cardLogos, id: \.self) { logo in
                    CardView(
                        color: .finRed,
                        balance: "1 234 567,89 €",
                        balanceTitle: "Доступный остаток",
                        logo: logo,
                        cardNumber: "**** **** **** 1234",
                        cardHolder: "Александр Александровский",
                        expirationDate: "11/28",
                        cvv: "835"
                    )
                    .frame(width: CGFloat(width))
                }
            }
        }
        .padding()
    }
    .environment(\.locale, Locale(identifier: "ru"))
    .environment(\.dynamicTypeSize, .xxLarge)
}
