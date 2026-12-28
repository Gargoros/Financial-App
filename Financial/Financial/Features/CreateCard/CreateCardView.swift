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
                    
                    createCardButton
                }
            }
        }
        .onAppear {
            createCard.generateCard()
        }
        .alert("Unable to create card", isPresented: $showError){
            Button("Ok", role: .cancel) {}
        } message: {
            Text(errorMessage)
        }
    }
    private func onCreateTapped() {
        Task {
            do {
                try await createCard.createCard(for: account)
                dismiss()
            } catch {
                errorMessage = error.localizedDescription
                showError = true
            }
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
    var createCardButton: some View {
        Button {
            onCreateTapped()
        } label: {
            Group {
                if createCard.isSaving {
                    ProgressView()
                        .tint(Color.finWhite)
                } else {
                    Text("CREATE CARD")
                        .customFont(.custom(.bold, 22))
                }
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 44)
            .background(Color.finPrussianBlue)
            .foregroundStyle(Color.finWhite)
            .clipShape(RoundedRectangle(cornerRadius: 6))
        }
        .disabled(createCard.isSaving)
        .padding(.horizontal, 20)
        .padding(.vertical, 30)
        
    }
}

#Preview {
    CreateCardView()
        .environmentObject(CreateCardViewModel())
        .environmentObject(MockAccountPreviewService.accountWithoutCard)
}
