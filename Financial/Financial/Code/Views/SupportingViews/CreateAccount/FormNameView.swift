//
//  FormNameView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct LastNameView: View {
    @State var lastName = "Last Name"
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            HStack(alignment: .center, spacing: 0) {
                Text("LAST NAME")
                    .customFont(.custom(.bold, 14))
                    .foregroundColor(.basePrussianBlue)
                
                TextField("Last Name", text: self.$lastName)
                    .multilineTextAlignment(.trailing)
                    .customFont(.custom(.medium, 14))
                    .padding(.trailing, 10)
            }
            .padding(.horizontal, 0)
        }
        .frame(height: 40)
        .padding(.top, 10)
    }
}

struct FirstNameView: View {
    @State var firstName = "First Name"
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            HStack(alignment: .center, spacing: 0) {
                Text("FIRST NAME")
                    .customFont(.custom(.bold, 14))
                    .foregroundColor(.basePrussianBlue)
                
                TextField("First Name", text: $firstName)
                    .multilineTextAlignment(.trailing)
                    .customFont(.custom(.medium, 14))
                    .padding(.trailing, 10)
            }
            .padding(.horizontal, 0)
        }
        .frame(height: 40)
        .padding(.top, 10)
    }
}

struct CardLimitView: View {
    @State var limit = "Credit Limit"
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            HStack(alignment: .center, spacing: 0) {
                
                Text("CREDIT LIMIT")
                    .customFont(.custom(.bold, 14))
                    .foregroundColor(.basePrussianBlue)
                
                TextField("Credit Limit", text: $limit, onEditingChanged: { _ in
                    
                }, onCommit: {
                    
                }).multilineTextAlignment(.trailing)
                    .customFont(.custom(.medium, 14))
                    .padding(.trailing, limit == "" ? -5 : 10)
                
                Button(action: {
                    limit = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .opacity(limit == "" ? 0 : 1)
                        .offset(x: limit == "" ? 35 : 0)
                        .padding(.trailing, limit == "" ? 0 : 5)
                }
            }
            .padding(.horizontal, 0)
            
            Divider()
        }
        .frame(height: 40)
        .padding(.top, 10)
    }
}

struct FormTextField: View {
    
    @State private var value = ""
    var text = ""
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            HStack(alignment: .center, spacing: 0) {
                Text(text.uppercased())
                    .customFont(.custom(.bold, 14))
                    .foregroundStyle(Color.basePrussianBlue)
                
                TextField(text.uppercased(), text: $value, onEditingChanged: { _ in
                    // some text
                }) {
                    print("\(value)")
                }
                .multilineTextAlignment(.trailing)
                .customFont(.custom(.medium, 14))
                .padding(.trailing, value == "" ? -5 : 10)
                
                Button {
                    value = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .opacity(value == "" ? 35 : 0)
                        .offset(x: value == "" ? 0 : 5)
                        .padding(.trailing, value == "" ? 0 : 5)
                }
            }
            .padding(.horizontal, 0)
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
        FormTextField(text: "First Name")
    }
    
}
