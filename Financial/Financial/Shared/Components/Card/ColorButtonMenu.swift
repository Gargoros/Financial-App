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
    private let columns = [
        GridItem(.adaptive(minimum: 44), spacing: 8)
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 8) {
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
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
}

#Preview("Card stress test") {
    @Previewable @State var selectedCardColorType = 0
    ScrollView {
        VStack(spacing: 20) {
            ForEach([260, 300, 350, 400], id: \.self) { width in
                ColorButtonMenu(
                    uiColors: CardConfiguration.uiColors,
                    selectedCardColorType: $selectedCardColorType)
                .frame(width: CGFloat(width))
            }
        }
        .padding()
    }
    .environment(\.dynamicTypeSize, .xxLarge)
}
