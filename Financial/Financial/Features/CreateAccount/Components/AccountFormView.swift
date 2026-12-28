//
//  AccountFormView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct AccountFormView: View {
    
    @EnvironmentObject var model: CreateAccountViewModel
    @ScaledMetric private var debitFormHeight: CGFloat = 110
    @ScaledMetric private var creditFormHeight: CGFloat = 160
        
    var body: some View {
        List {
            Section {
                FormTextFieldView(
                    title: "FIRST NAME",
                    placeholder: "First Name",
                    text: $model.firstName
                )
                FormTextFieldView(
                    title: "LAST NAME",
                    placeholder: "Last Name",
                    text: $model.lastName
                )
                if model.isCreditCard {
                    CardLimitView()
                }
            }
            .listRowSeparator(.hidden)
            .listRowBackground(Color.finWhite)
            .listRowInsets(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
        }
        .listStyle(GroupedListStyle())
        .scrollContentBackground(.hidden)
        .scrollDisabled(true)
        .frame(height: model.isCreditCard ? creditFormHeight : debitFormHeight)
        .background(Color.finWhite)
        .contentMargins(.vertical, 0, for: .scrollContent)
        
    }
}

#Preview("Account Form") {
    @Previewable @StateObject var model = CreateAccountViewModel()

    VStack(spacing: 20) {
        Picker("Account Type", selection: $model.selectedAccountType) {
            ForEach(CardConfiguration.accountTypes.indices, id: \.self) { index in
                Text(CardConfiguration.accountTypes[index].localizedTitle)
                    .tag(index)
            }
        }
        .pickerStyle(.segmented)

        AccountFormView()
            .environmentObject(model)

        Spacer()
    }
    .padding()
    .environment(\.locale, Locale(identifier: "ru"))
    .dynamicTypeSize(.accessibility1)
}
