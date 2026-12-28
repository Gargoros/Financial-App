//
//  CardLimitView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct CardLimitView: View {
    @EnvironmentObject var model: CreateAccountViewModel
    @FocusState private var isFocused: Bool
    
    private var creditLimitBinding: Binding<String> {
        Binding(
            get: {
                model.limit
            },
            set: { newValue in
                model.updateCreditLimit(from: newValue)
            }
        )
    }
    
    var body: some View {
        HStack(alignment: .center, spacing: 8) {
            
            Text("CREDIT LIMIT")
                .customFont(.custom(.bold, 14))
                .foregroundColor(.finPrussianBlue)
            
            TextField("Credit Limit", text: creditLimitBinding)
                .multilineTextAlignment(.trailing)
                .customFont(.custom(.medium, 14))
                .keyboardType(model.selectedCurrency.fractionDigits == 0 ? .numberPad : .decimalPad)
                .focused($isFocused)
                .onChange(of: isFocused) { _, newValue in
                    if newValue { model.unformatCreditLimit() }
                    else { model.formatCreditLimit() }
                }
                .onChange(of: model.selectedCurrency) { _, _ in
                    isFocused = false
                    model.handleCurrencyChange()
                }
                .toolbar {
                    ToolbarItemGroup(placement: .keyboard) {
                        Spacer()
                        Button("Done") {
                            isFocused = false
                        }
                    }
                }
            if !model.limit.isEmpty {
                Button(action: {
                    model.clearCreditLimit()
                }) {
                    Image(systemName: "xmark.circle.fill")
                }
                .buttonStyle(.plain)
            }
        }
        .frame(minHeight: 44)
    }

}

#Preview {
    CardLimitView()
        .environmentObject(CreateAccountViewModel())
    
}
