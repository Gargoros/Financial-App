//
//  CurrencyPickerView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 24/12/2026.
//

import SwiftUI

struct CurrencyPickerView: View {
    
    @Binding var selectedCurrency: Currency
    
    var body: some View {
        Picker("Currency", selection: $selectedCurrency) {
            ForEach(Currency.allCases, id: \.self) { currency in
                Text(currency.displayName)
                    .tag(currency)
            }
        }
        .pickerStyle(.menu)
    }
}

#Preview {
    @Previewable @State var selectedCurrency: Currency = .usd
    
    CurrencyPickerView(selectedCurrency: $selectedCurrency)
}
