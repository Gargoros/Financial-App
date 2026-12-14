//
//  CardView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CardView: View {
    var body: some View {
        ZStack {
            HStack(spacing: -116) {
                Image(.leftCard)
                    .renderingMode(.template)
                    .foregroundStyle(.black)
                Image(.rightCard)
                    .renderingMode(.template)
                    .foregroundStyle(.black)
                    .opacity(0.94)
            }
            VStack {
                HStack {
                    Image(.checkmark)
                    VStack(alignment: .leading, spacing: -6) {
                        Text("$99,999")
                            .customFont(.custom(.bold, 20))
                        Text("Avaliable Balance")
                            .customFont(.custom(.ultralight, 10))
                    }
                    Spacer()
                    Image(.visaLogo)
                }
                .padding(.horizontal, 20)
                HStack{
                    HStack{
                        Text("****")
                        Text("****")
                        Text("****")
                        Text("9999")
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
                        Text("999")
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

#Preview(traits: .fixedLayout(width: 300, height: 180)) {
    CardView()
}
