//
//  FormTextFieldView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 28/12/2026.
//

import SwiftUI

struct FormTextFieldView: View {
    let title: LocalizedStringKey
    let placeholder: LocalizedStringKey
    @Binding var text: String
    
    var body: some View {
        HStack(spacing: 8) {
            Text(title)
                .customFont(.custom(.bold, 14))
                .foregroundStyle(Color.finRegalBlue)
            TextField(placeholder, text: $text)
                .multilineTextAlignment(.trailing)
                .customFont(.custom(.medium, 14))
        }
        .frame(minHeight: 44)
    }
}

#Preview {
    @Previewable @State var text = ""
    FormTextFieldView(
        title: "Title",
        placeholder: "PlaceHolder",
        text: $text)
}
