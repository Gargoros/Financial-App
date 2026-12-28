//
//  TransactionItemView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct TransactionItemView: View {
    var body: some View {
        HStack{
            Image(.iconCard)
            VStack(alignment: .leading) {
                Text("Payment")
                    .customFont(.custom(.bold, 20))
                    .foregroundStyle(Color.finPrussianBlue)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                Text("Payment from Andre")
                    .customFont(.custom(.bold, 14))
                    .foregroundStyle(Color.finHokiBlue)
                    .lineLimit(2)
                    .minimumScaleFactor(0.7)
            }
            .padding(.leading, 16)
            Spacer(minLength: 0)
            VStack(alignment: .trailing) {
                Text("-$50.68")
                    .customFont(.custom(.bold, 20))
                    .foregroundStyle(Color.finJungleGreen)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                Text("Aug 26")
                    .customFont(.custom(.bold, 14))
                    .foregroundStyle(Color.finHokiBlue)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, minHeight: 80)
        .background(RoundedBackgroundView())
    }
}

#Preview("Transaction stress test") {
    ScrollView {
        VStack(spacing: 30) {
            ForEach([260, 301, 350, 400], id: \.self) { width in
                VStack {
                    Text("Width: \(width)")
                    
                    TransactionItemView()
                        .frame(width: CGFloat(width))
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
    .background(Color.finLightGray)
    .environment(\.locale, Locale(identifier: "ru"))
    .dynamicTypeSize(.accessibility1)
}
