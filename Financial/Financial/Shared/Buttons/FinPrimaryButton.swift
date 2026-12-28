//
//  FinPrimaryButton.swift
//  Financial
//
//  Created by Mikhail Zhachko on 28/12/2026.
//

import SwiftUI

struct FinPrimaryButton: View {
    
    @Environment(\.isEnabled) private var isEnabled
    let title: LocalizedStringKey
    let isLoading: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Group {
                if isLoading {
                    ProgressView()
                        .tint(Color.finWhite)
                } else {
                    Text(title)
                        .customFont(.custom(.bold, 22))
                }
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 44)
            .background(Color.finPrussianBlue)
            .foregroundStyle(Color.finWhite)
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .padding(3)
            .overlay {
                RoundedRectangle(cornerRadius: 6)
                    .strokeBorder(Color.finPrussianBlue, lineWidth: 2)
            }
        }
        .disabled(isLoading)
        .opacity(isActive ? 1.0 : 0.5)
        .animation(.easeInOut(duration: 0.3), value: isActive)
    }
    private var isActive: Bool {
        isEnabled && !isLoading
    }
}

#Preview {
    VStack {
        FinPrimaryButton(title: "Title True", isLoading: true, action: {})
        FinPrimaryButton(title: "Title False", isLoading: false, action: {})
    }
    
}
