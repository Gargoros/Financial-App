//
//  CreateAccountView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CreateAccountView: View {
    var body: some View {
        ZStack {
            Color.baseWhite
                .ignoresSafeArea()
            VStack {
                header
                ScrollView {
                    main
                }
            }
        }
    }
}

private extension CreateAccountView {
    var header: some View {
        VStack(spacing: -8) {
            Text("CREATE AN ACCOUNT")
                .foregroundStyle(Color.basePrussianBlue)
                .customFont(.custom(.bold, 24))
            
            Text("Add a new account")
                .foregroundStyle(Color.baseDustyGray)
                .customFont(.custom(.demibold, 16))
        }
        .padding(.bottom, 20)
    }
    var createAccountBtn: some View {
        Button {
            // action
        } label: {
            ZStack {
                Text("CREATE ACCOUNT")
                    .customFont(.custom(.bold, 22))
                    .frame(width: 294, height: 34)
                    .background(Color.basePrussianBlue)
                    .cornerRadius(4)
                    .foregroundStyle(Color.white)
                RoundedRectangle(cornerRadius: 6)
                    .stroke(lineWidth: 2)
                    .foregroundStyle(Color.basePrussianBlue)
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
                    .foregroundStyle(Color.basePrussianBlue)
                    .padding(.leading, 10)
                Divider()
            }
            .padding(.top, 15)
            HStack(alignment: .center) {
                AccountTypeView()
                Spacer()
            }
            .padding(.leading, 10)
        }
    }
    var main: some View {
        ScrollView {
            VStack {
                accountSelector
                AccountFormView()
                VStack {
                    CreditCardTypeMenuView()
                    CardView()
                        .padding(.vertical, 20)
                    ColorButtonMenu()
                    Spacer()
                }
                .padding(.top, 0)
            }
            createAccountBtn
        }
    }
}

#Preview {
    CreateAccountView()
}
