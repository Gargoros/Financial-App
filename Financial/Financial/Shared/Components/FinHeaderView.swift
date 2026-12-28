//
//  FinHeaderView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 28/12/2026.
//

import SwiftUI

struct FinHeaderView: View {
    
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey
    
    var body: some View {
        VStack(spacing: 0) {
            Text(title)
                .foregroundStyle(Color.finPrussianBlue)
                .customFont(.custom(.bold, 24))
            
            Text(subtitle)
                .foregroundStyle(Color.finDustyGray)
                .customFont(.custom(.demibold, 16))
        }
        .multilineTextAlignment(.center)
    }
}

#Preview("English") {
    FinHeaderView(
        title: "CREATE AN ACCOUNT",
        subtitle: "Add a new account"
    )
    .environment(\.locale, Locale(identifier: "en"))
    .padding()
}

#Preview("Russian") {
    FinHeaderView(
        title: "CREATE AN ACCOUNT",
        subtitle: "Add a new account"
    )
    .environment(\.locale, Locale(identifier: "ru"))
    .dynamicTypeSize(.accessibility1)
    .padding()
}
