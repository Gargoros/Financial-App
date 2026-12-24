//
//  AccountTypeView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountTypeView: View {
    
    @EnvironmentObject var model: CreateAccountViewModel
    
    var body: some View {
        HStack(spacing: 15) {
            ForEach(CardConfiguration.accountTypes.indices, id: \.self) { index in
                let isSelected = model.selectedAccountType == index
                Button {
                    model.selectedAccountType = index
                } label: {
                    HStack {
                        ZStack {
                            Circle()
                                .fill(isSelected ? Color.finPrussianBlue : Color.finDustyGray)
                                .frame(width: 18, height: 18)
                            Image(.checkmarkSelector)
                                .resizable()
                                .renderingMode(.template)
                                .frame(width: 10, height: 8)
                                .foregroundStyle(isSelected ? Color.white : Color.clear)
                        }
                        Text(CardConfiguration.accountTypes[index].localizedTitle)
                            .customFont(.custom(.medium, 14))
                            .foregroundStyle(Color.finDustyGray)
                    }
                }
                .buttonStyle(PlainButtonStyle())
            }
            Spacer()
        }
    }
}

#Preview {
    AccountTypeView()
        .environmentObject(CreateAccountViewModel())
}
