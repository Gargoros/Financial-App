//
//  CreateCardView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 23/12/2026.
//

import SwiftUI

struct CreateCardView: View {
    
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var account: Account
    @EnvironmentObject var createCard: CreateCardViewModel
    
    @State private var showError = false
    @State private var errorMessage = ""
    
    var body: some View {
        ZStack {
            Color.finWhite.ignoresSafeArea()
            
            ScrollView {
                VStack {
                    header
                    
                    CreditCardTypeMenuView(
                        logos: CardConfiguration.selectorLogos,
                        selectedCardType: $createCard.selectedCardType)
                    CardView(
                        color: Color(createCard.selectedCardColor),
                        balance: account.displayBalance,
                        balanceTitle: account.balanceTitle,
                        logo: CardConfiguration.cardLogos[createCard.selectedCardType],
                        cardNumber: createCard.maskedCardNumber,
                        cardHolder: account.fullName,
                        expirationDate: createCard.displayExpDate,
                        cvv: createCard.cvv
                    )
                    .padding(.vertical, 20)
                    
                    ColorButtonMenu(
                        uiColors: CardConfiguration.uiColors,
                        selectedCardColorType: $createCard.selectedCardColorType)
                }
            }
        }
        .onAppear {
            createCard.generateCard()
        }
    }
}

private extension CreateCardView {
    var header: some View {
        VStack(spacing: -8) {
            Text("CREATE A CARD")
                .foregroundStyle(Color.finPrussianBlue)
                .customFont(.custom(.bold, 24))
            
            Text("Add a new card")
                .foregroundStyle(Color.finDustyGray)
                .customFont(.custom(.demibold, 16))
        }
        .padding(.bottom, 20)
    }
}

#Preview {
    CreateCardView()
        .environmentObject(CreateCardViewModel())
        .environmentObject(MockAccountPreviewService.accountWithoutCard)
}
