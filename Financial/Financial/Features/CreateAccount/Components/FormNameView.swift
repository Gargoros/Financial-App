//
//  FormNameView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct FirstNameView: View {
    @EnvironmentObject var model: CreateAccountViewModel
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            HStack(alignment: .center, spacing: 0) {
                Text("FIRST NAME")
                    .customFont(.custom(.bold, 14))
                    .foregroundColor(.finPrussianBlue)
                
                TextField("First Name", text: $model.firstName)
                    .multilineTextAlignment(.trailing)
                    .customFont(.custom(.medium, 14))
                    .padding(.trailing, 10)
            }
            .padding(.horizontal, 10)
        }
        .frame(height: 40)
        .padding(.top, 10)
    }
}

struct LastNameView: View {
    @EnvironmentObject var model: CreateAccountViewModel
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            HStack(alignment: .center, spacing: 0) {
                Text("LAST NAME")
                    .customFont(.custom(.bold, 14))
                    .foregroundColor(.finPrussianBlue)
                
                TextField("Last Name", text: $model.lastName)
                    .multilineTextAlignment(.trailing)
                    .customFont(.custom(.medium, 14))
                    .padding(.trailing, 10)
            }
            .padding(.horizontal, 10)
        }
        .frame(height: 40)
        .padding(.top, 10)
    }
}



struct CardLimitView: View {
    @EnvironmentObject var model: CreateAccountViewModel
    @FocusState private var isFocused: Bool
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            HStack(alignment: .center, spacing: 0) {
                
                Text("CREDIT LIMIT")
                    .customFont(.custom(.bold, 14))
                    .foregroundColor(.finPrussianBlue)
                
                TextField("Credit Limit", text: $model.limit)
                    .multilineTextAlignment(.trailing)
                    .customFont(.custom(.medium, 14))
                    .padding(.trailing, model.limit.isEmpty ? -5 : 10)
                    .keyboardType(.numberPad)
                    .focused($isFocused)
                    .onChange(of: isFocused) { _, newValue in
                        if newValue { model.unformatCreditLimit() }
                        else { model.formatCreditLimit() }
                    }
                    .onChange(of: model.limit, { _, newValue in
                        if isFocused {
                            model.creditLimit = Float(newValue) ?? 0
                        }
                    })
                    .onChange(of: model.selectedCurrency, { _, _ in
                        if !isFocused {
                            model.updateCreditLimitCurrency()
                        }
                    })
                    .toolbar {
                        ToolbarItemGroup(placement: .keyboard) {
                            Spacer()
                            Button("Done") {
                                isFocused = false
                            }
                        }
                    }
                
                Button(action: {
                    model.clearCreditLimit()
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .opacity(model.limit.isEmpty ? 0 : 1)
                        .offset(x: model.limit.isEmpty ? 35 : 0)
                        .padding(.trailing, model.limit.isEmpty ? 0 : 5)
                }
            }
            .padding(.horizontal, 10)
            
            Divider()
        }
        .frame(height: 40)
        .padding(.top, 10)
    }
}


#Preview {
    VStack {
        LastNameView()
        FirstNameView()
        CardLimitView()
    }
    .environmentObject(CreateAccountViewModel())
    
}
