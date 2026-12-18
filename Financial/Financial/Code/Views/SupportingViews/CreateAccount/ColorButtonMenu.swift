//
//  ColorButtonMenu.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct ColorButtonMenu: View {
    
    @EnvironmentObject var model: CreateAccountViewModel
    
    var body: some View {
        HStack {
            ForEach(model.colors.indices, id: \.self) { index in
                
                let isSelected = model.selectedCardColorType == index
                
                Button {
                    model.selectedCardColorType = index
                    model.selectedCardColor = model.uiColors[index]
                } label: {
                    ZStack {
                        ColorView(color: model.colors[index])
                        Image(.checkmarkSelector)
                            .resizable()
                            .renderingMode(.template)
                            .opacity(isSelected ? 1 : 0)
                            .frame(width: 12.0, height: 10.0)
                            .foregroundStyle(Color.white)
                    }
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
}

#Preview {
    ColorButtonMenu()
        .environmentObject(CreateAccountViewModel())
}
