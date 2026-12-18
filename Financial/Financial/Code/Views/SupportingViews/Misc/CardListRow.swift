//
//  CardListRow.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CardListRow: View {
    @EnvironmentObject var account: Account
    
    var body: some View {
        VStack {
            cardBody()
        }
    }
}

private extension CardListRow {

    func cardBody() -> some View {
        ZStack {
            HStack(spacing: -116) {
                Image(.leftCard)
                    .renderingMode(.template)
                    .foregroundStyle(Color(account.card?.color ?? "black"))
                Image(.rightCard)
                    .renderingMode(.template)
                    .foregroundStyle(Color(account.card?.color ?? "black"))
                    .opacity(0.94)
            }
            VStack {
                HStack {
                    Image(.finCheckmark)
                    VStack(alignment: .leading, spacing: -6) {
                        Text("\(account.displayBalance)")
                            .customFont(.custom(.bold, 20))
                        Text("Avaliable Balance")
                            .customFont(.custom(.ultralight, 10))
                    }
                    Spacer()
                    Image("\(account.card)")
                }
                .padding(.horizontal, 20)
                HStack{
                    HStack{
                        Text("****")
                        Text("****")
                        Text("****")
                        Text("\(account.acctNumber)")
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
                        Text("Craig Clayton")
                            .customFont(.custom(.black, 16))
                    }
                    Spacer()
                    VStack(alignment: .leading) {
                        Text("EXPIRES")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.finRockBlue)
                        Text("08/22")
                            .customFont(.custom(.black, 16))
                    }
                    VStack(alignment: .leading) {
                        Text("CVV")
                            .customFont(.custom(.bold, 11))
                            .foregroundStyle(Color.finRockBlue)
                        Text("\(account.card?.cvv)")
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

#Preview {
    CardListRow()
        .environmentObject(MockAccountPreviewService.creditAccount)
}
