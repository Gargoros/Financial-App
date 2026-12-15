//
//  ColorView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct ColorView: View {
    
    let color: Color
    
    var body: some View {
        ZStack {
            Circle()
                .fill(color)
                .frame(width: 24, height: 24)
            Circle()
                .stroke(lineWidth: 1)
                .frame(width: 30, height: 30)
        }
    }
}

#Preview {
    ColorView(color: Color.black)
}
