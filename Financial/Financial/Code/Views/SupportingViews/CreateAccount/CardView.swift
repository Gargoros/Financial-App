//
//  CardView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CardView: View {
    
    @EnvironmentObject var model: CreateAccountViewModel
    
    var body: some View {
        ZStack {
            HStack(spacing: -116) {
                Image(.leftCard)
                    .renderingMode(.template)
                    .foregroundStyle(Color(uiColor: model.selectedCardColor))
                Image(.rightCard)
                    .renderingMode(.template)
                    .foregroundStyle(Color(uiColor: model.selectedCardColor))
                    .opacity(0.94)
            }
            VStack {
                HStack {
                    Image(.finCheckmark)
                    VStack(alignment: .leading, spacing: -6) {
                        Text(model.displayBalance)
                            .customFont(.custom(.bold, 20))
                        Text(model.isCreditCard ? "Credit Limit" : "Available Balance")
                            .customFont(.custom(.ultralight, 10))
                    }
                    Spacer()
                    Image(model.cardLogos[model.selectedCardType])
                }
                .padding(.horizontal, 20)
                HStack{
                    HStack{
                        Text(model.maskedCardNumber)
                            .customFont(.custom(.black, 20))
                    }
                    .customFont(.custom(.black, 17))
                    Spacer()
                }
                .padding(.top, 15)
                .padding(.horizontal, 20)
                
                Spacer()
                
                HStack {
                    VStack(alignment: .leading) {
                        Text("CARD HOLDER")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.finRockBlue)
                        Text("\(model.firstName) \(model.lastName)")
                            .customFont(.custom(.black, 16))
                    }
                    Spacer()
                    VStack(alignment: .leading) {
                        Text("EXPIRES")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.finRockBlue)
                        Text(model.displayExpDate)
                            .customFont(.custom(.black, 16))
                    }
                    VStack(alignment: .leading) {
                        Text("CVV")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.finRockBlue)
                        Text(model.cvv)
                            .customFont(.custom(.black, 16))
                    }
                }
            }
            .frame(width: 280, height: 160)
            .padding(10)
            .foregroundStyle(Color.finWhite)
        }
    }
}

#Preview(traits: .fixedLayout(width: 300, height: 180)) {
    CardView()
        .environmentObject(CreateAccountViewModel())
}
