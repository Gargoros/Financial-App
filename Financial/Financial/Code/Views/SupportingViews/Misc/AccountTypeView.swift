//
//  AccountTypeView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountTypeView: View {
    var body: some View {
        HStack(spacing: 15) {
            ForEach(0..<2) { index in
                Button {
                    // action
                } label: {
                    HStack {
                        ZStack {
                            Circle()
                                .fill(Color.basePrussianBlue)
                                .frame(width: 18, height: 18)
                            Image(.checkmarkSelector)
                                .resizable()
                                .renderingMode(.template)
                                .frame(width: 10, height: 8)
                                .foregroundStyle(Color.white)
                        }
                        Text("Account Types")
                            .customFont(.custom(.medium, 14))
                            .foregroundStyle(Color.baseDustyGray)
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
}
