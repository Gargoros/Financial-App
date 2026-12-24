//
//  CreateAccountView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CreateAccountView: View {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var model: CreateAccountViewModel
    @State private var showError = false
    @State private var errorMessage = ""
    
    var body: some View {
        ZStack {
            Color.finWhite
                .ignoresSafeArea()
            VStack {
                header
                ScrollView {
                    main
                }
            }
        }
        .onAppear {
            model.initAccount()
        }
        .alert("Unable to create account", isPresented: $showError) {
            Button("Ok", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
    }
    func onCreateTapped() {
        Task {
            do {
                try await model.createAccount()
                dismiss()
            } catch {
                errorMessage = error.localizedDescription
                showError = true
            }
        }
    }
}

private extension CreateAccountView {
    var header: some View {
        VStack(spacing: -8) {
            Text("CREATE AN ACCOUNT")
                .foregroundStyle(Color.finPrussianBlue)
                .customFont(.custom(.bold, 24))
            
            Text("Add a new account")
                .foregroundStyle(Color.finDustyGray)
                .customFont(.custom(.demibold, 16))
        }
        .padding(.bottom, 20)
    }
    var createAccountBtn: some View {
        Button {
            onCreateTapped()
        } label: {
            ZStack {
                Group {
                    if model.isSaving {
                        ProgressView()
                            .tint(Color.finWhite)
                    } else {
                        Text("CREATE ACCOUNT")
                            .customFont(.custom(.bold, 22))
                    }
                }
                .frame(width: 294, height: 34)
                .background(Color.finPrussianBlue)
                .cornerRadius(4)
                .foregroundStyle(Color.white)
                RoundedRectangle(cornerRadius: 6)
                    .stroke(lineWidth: 2)
                    .foregroundStyle(Color.finPrussianBlue)
                    .frame(width: 300, height: 40)
            }
        }
        .padding(.top, 50)
        .padding(.bottom, 20)
    }
    var accountSelector: some View {
        VStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("SELECT AN ACCOUNT TYPE")
                    .customFont(.custom(.bold, 18))
                    .foregroundStyle(Color.finPrussianBlue)
                    .padding(.leading, 10)
                Divider()
            }
            .padding(.top, 15)
            HStack(alignment: .center) {
                AccountTypeView()
                CurrencyPickerView(selectedCurrency: $model.selectedCurrency)
                Spacer()
            }
            .padding(.leading, 10)
        }
    }
    
    var main: some View {
        VStack {
            accountSelector
            AccountFormView()
            VStack {
                CreditCardTypeMenuView(
                    logos: CardConfiguration.selectorLogos,
                    selectedCardType: $model.selectedCardType)
                CardView(
                    color: Color(uiColor: model.selectedCardColor),
                    balance: model.displayBalance,
                    balanceTitle: CardConfiguration.accountTypes[model.selectedAccountType].balanceTitle,
                    logo: CardConfiguration.cardLogos[model.selectedCardType],
                    cardNumber: model.maskedCardNumber,
                    cardHolder: "\(model.firstName) \(model.lastName)",
                    expirationDate: model.displayExpDate,
                    cvv: model.cvv
                )
                .padding(.vertical, 20)
                ColorButtonMenu(uiColors: CardConfiguration.uiColors, selectedCardColorType: $model.selectedCardColorType)
                Spacer()
            }
            .padding(.top, 10)
            createAccountBtn
                .disabled(!model.canSave)
                .opacity(model.canSave ? 1.0 : 0.5)
                .animation(.easeInOut(duration: 0.3), value: model.canSave)
        }
        
    }
}

#Preview {
    CreateAccountView()
        .environmentObject(CreateAccountViewModel())
}
