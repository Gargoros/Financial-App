//
//  ColorButtonMenu.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct ColorButtonMenu: View {
    
    private var selectedSegment: Int = 0
    private var selectedColor: Color = Color.baseEndeavourBlue
    private var colors: [Color] = [
        Color.baseEndeavourBlue,
        Color.orange,
        Color.black,
        Color.red,
        Color.green,
        Color.purple,
        Color.gray
    ]
    
    var body: some View {
        HStack {
            ForEach(0..<colors.count, id: \.self) { index in
                Button {
                    // action
                } label: {
                    ZStack {
                        ColorView(color: colors[index])
                        Image(.checkmarkSelector)
                            .resizable()
                            .renderingMode(.template)
                            .opacity(selectedSegment == index ? 1 : 0)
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
}
