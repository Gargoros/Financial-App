//
//  CardListRow.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CardListRow: View {
    var cardBalances = [
        "$999,999",
        "$49,699",
        "$2,359",
    ]
    var cardColors = [
        Color.black,
        Color.basePrussianBlue,
        Color.orange
    ]
    var cardLogos = [
        "mc-logo-selector",
        "visa-logo",
        "am-logo"
    ]
    var cardNumbers = [
        "3425",
        "9231",
        "8854"
    ]
    var cardCVVs = [
        "123",
        "342",
        "545"
    ]
    
    var body: some View {
        VStack {
            ForEach(0..<3) { index in
                cardBody(index: index)
            }
        }
    }
}

private extension CardListRow {

    func cardBody(index: Int) -> some View {
        ZStack {
            HStack(spacing: -116) {
                Image(.leftCard)
                    .renderingMode(.template)
                    .foregroundStyle(cardColors[index])
                Image(.rightCard)
                    .renderingMode(.template)
                    .foregroundStyle(cardColors[index])
                    .opacity(0.94)
            }
            VStack {
                HStack {
                    Image(.checkmark)
                    VStack(alignment: .leading, spacing: -6) {
                        Text(cardBalances[index])
                            .customFont(.custom(.bold, 20))
                        Text("Avaliable Balance")
                            .customFont(.custom(.ultralight, 10))
                    }
                    Spacer()
                    Image(cardLogos[index])
                }
                .padding(.horizontal, 20)
                HStack{
                    HStack{
                        Text("****")
                        Text("****")
                        Text("****")
                        Text(cardNumbers[index])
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
                            .foregroundStyle(Color.baseRockBlue)
                        Text("Craig Clayton")
                            .customFont(.custom(.black, 16))
                    }
                    Spacer()
                    VStack(alignment: .leading) {
                        Text("EXPIRES")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.baseRockBlue)
                        Text("08/22")
                            .customFont(.custom(.black, 16))
                    }
                    VStack(alignment: .leading) {
                        Text("CVV")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.baseRockBlue)
                        Text(cardCVVs[index])
                            .customFont(.custom(.black, 16))
                    }
                }
            }
            .frame(width: 280, height: 160)
            .padding(10)
            .foregroundStyle(Color.baseWhite)
        }
    }
}

#Preview {
    CardListRow()
}
