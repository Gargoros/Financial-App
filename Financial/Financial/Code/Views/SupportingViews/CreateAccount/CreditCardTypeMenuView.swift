//
//  CreditCardTypeMenuView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CreditCardTypeMenuView: View {
    
    let logos = [
        "mc-logo-selector",
        "visa-logo-selector",
        "am-logo-selector"
    ]
    
    var body: some View {
        VStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("SELECT A CARD TYPE")
                    .customFont(.custom(.bold, 18))
                    .foregroundStyle(Color.basePrussianBlue)
                    .padding(.leading, 10)
                Divider()
            }
            .padding(.top, 15)
            HStack {
                ForEach(0..<logos.count, id: \.self) { index in
                    Button {
                        // action
                    } label: {
                        VStack {
                            Image(logos[index])
                            Image(.checkmarkOutlineSelector)
                        }
                    }
                    .buttonStyle(CreditCardStyle())
                }
            }
            .padding(.top, 20)
        }
        .background(Color.clear)
    }
}

#Preview {
    CreditCardTypeMenuView()
}
