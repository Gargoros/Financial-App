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
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.finDustyGray, style: StrokeStyle(lineWidth: 2, dash: [8, 5]))
                VStack(spacing: 20) {
                    Image(systemName: "plus.circle.fill")
                        .resizable()
                        .foregroundStyle(Color.finRegalBlue)
                        .frame(width: 45, height: 45)
                    Text("ADD NEW CARD")
                        .customFont(.custom(.black, 24))
                        .foregroundStyle(Color.finRegalBlue)
                }
            }
            .frame(width: 300, height: 180)
        }
        .buttonStyle(.plain)

    }
}

#Preview {
    EmptyCardView() {
        print("Add new card tapped")
    }
}
