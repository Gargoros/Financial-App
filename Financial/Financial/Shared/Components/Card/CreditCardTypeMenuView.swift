//
//  CreditCardTypeMenuView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CreditCardTypeMenuView: View {
    let logos: [String]
    @Binding var selectedCardType: Int
        
    var body: some View {
        VStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("SELECT A CARD TYPE")
                    .customFont(.custom(.bold, 18))
                    .foregroundStyle(Color.finPrussianBlue)
                    .padding(.leading, 10)
                Divider()
            }
            .padding(.top, 15)
            HStack {
                ForEach(logos.indices, id: \.self) { index in
                    let logo = logos[index]
                    let isSelected = selectedCardType == index
                    Button {
                        selectedCardType = index
                    } label: {
                        VStack(spacing: 10) {
                            Image(logo)
                            Image(systemName: "creditcard.fill")
                                
                                .foregroundStyle(.finJungleGreen)
                                .opacity(isSelected ? 1.0 : 0.0)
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
    @Previewable @State var selectedCardType = 0
    
    CreditCardTypeMenuView(
        logos: ["visa-logo-selector",
                "mc-logo-selector",
                "am-logo-selector"
               ],
        selectedCardType: $selectedCardType)
}
