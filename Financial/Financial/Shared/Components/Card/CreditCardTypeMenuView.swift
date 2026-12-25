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
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: 60, maxHeight: 40)
                            Image(systemName: "creditcard.fill")
                                .foregroundStyle(.finRegalBlue)
                                .opacity(isSelected ? 1.0 : 0.0)
                                .animation(.easeInOut(duration: 0.2), value: isSelected)
                        }
                    }
                    .buttonStyle(CreditCardStyle())
                }
            }
            .padding(.top, 20)
        }
    }
}

#Preview("Card type selection") {
    @Previewable @State var selectedCardType = 0

    ScrollView {
        VStack(spacing: 20) {
            ForEach([260, 301, 350, 400], id: \.self) { width in
                VStack {
                    Text("Width: \(width)")

                    CreditCardTypeMenuView(
                        logos: CardConfiguration.selectorLogos,
                        selectedCardType: $selectedCardType
                    )
                    .frame(width: CGFloat(width))
                }
            }
        }
        .padding(.vertical)
    }
    .environment(\.locale, Locale(identifier: "ru"))
    .dynamicTypeSize(.xxLarge)
}
