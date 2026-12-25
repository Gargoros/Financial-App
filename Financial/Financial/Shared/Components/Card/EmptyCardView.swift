//
//  EmptyCardView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 23/12/2026.
//

import SwiftUI

struct EmptyCardView: View {
    
    let onAddCard: () -> Void
    
    var body: some View {
        
        Button (action:  onAddCard) {
            GeometryReader { geo in
                let layout = CardLayout(width: geo.size.width)
                
                ZStack {
                    RoundedRectangle(cornerRadius: layout.emptyCardCornerRadius)
                        .stroke(Color.finDustyGray, style: StrokeStyle(lineWidth: 2, dash: [8, 5]))
                    VStack(spacing: layout.emptyCardSpacing) {
                        Image(systemName: "plus.circle.fill")
                            .resizable()
                            .foregroundStyle(Color.finRegalBlue)
                            .frame(width: layout.emptyCardIcon, height: layout.emptyCardIcon)
                        Text("ADD NEW CARD")
                            .customFont(.custom(.black, layout.emptyCardTitleFontSize))
                            .foregroundStyle(Color.finRegalBlue)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                    }
                    .padding(.horizontal, layout.contentPadding)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .aspectRatio(CardLayout.aspectRatio, contentMode: .fit)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 20) {
            ForEach([260, 301, 350, 400], id: \.self) { width in
                    EmptyCardView() {
                        print("Add new card tapped")
                    }
                    .frame(width: CGFloat(width))
            }
        }
    }
    .environment(\.locale, Locale(identifier: "ru"))
    .dynamicTypeSize(.xxLarge)
}
