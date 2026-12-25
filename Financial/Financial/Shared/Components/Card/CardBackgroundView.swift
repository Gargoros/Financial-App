//
//  CardBackgroundView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 25/12/2026.
//

import SwiftUI

struct CardBackgroundView: View {
    
    let color: Color
    
    var body: some View {
        ZStack{
            Image(.leftCard)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .foregroundStyle(color)
                .frame(maxWidth: .infinity, alignment: .leading)
            Image(.rightCard)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .foregroundStyle(color)
                .opacity(0.84)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .aspectRatio(CardLayout.aspectRatio, contentMode: .fit)
    }
}

#Preview {
    CardBackgroundView(color: .red)
        .padding()
}
