//
//  ColorButtonMenu.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct ColorButtonMenu: View {
    
    let uiColors: [UIColor]
    @Binding var selectedCardColorType: Int
    
    var body: some View {
        HStack {
            ForEach(uiColors.indices, id: \.self) { index in
                
                let isSelected = selectedCardColorType == index
                
                Button {
                    selectedCardColorType = index
                } label: {
                    ZStack {
                        ColorView(color: Color(uiColors[index]))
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
    @Previewable @State var selectedCardColorType = 0
    ColorButtonMenu(
        uiColors: [.red, .gray, .purple],
        selectedCardColorType: $selectedCardColorType)
}
