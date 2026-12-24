//
//  TransactionItemView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct TransactionItemView: View {
    var body: some View {
        ZStack {
            RoundedBackgroundView()
            HStack{
                Image(.iconCard)
                VStack(alignment: .leading) {
                    Text("Payment")
                        .customFont(.custom(.bold, 20))
                        .foregroundStyle(Color.finPrussianBlue)
                    Text("Payment from Andre")
                        .customFont(.custom(.bold, 14))
                        .foregroundStyle(Color.finHokiBlue)
                }
                .padding(.leading, 20)
                Spacer()
                VStack(alignment: .trailing) {
                    Text("-$50.68")
                        .customFont(.custom(.bold, 20))
                        .foregroundStyle(Color.finJungleGreen)
                    Text("Aug 26")
                        .customFont(.custom(.bold, 14))
                        .foregroundStyle(Color.finHokiBlue)
                }
            }
            .padding(.horizontal, 15)
            .frame(height: 80)
        }
        .frame(minWidth: 0, maxWidth: .infinity)

    }
}

#Preview {
    TransactionItemView()
}
