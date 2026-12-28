//
//  HomeSubmenuView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct HomeSubmenuView: View {
    
    private let columns = [GridItem(.adaptive(minimum: 80), spacing: 10)]
    var body: some View {
        VStack(spacing: 0){
            HStack{
                Text("QUICK SERVICES")
                    .customFont(.custom(.bold, 20))
                    .padding(.horizontal, 2)
                    .foregroundStyle(Color.finPrussianBlue)
                Spacer()
            }
            Divider()
                .padding(.bottom, 10)
            LazyVGrid(columns: columns, spacing: 10) {
                menuButton(title: "ADD NEW", image: .iconSend) {}
                menuButton(title: "CARDS", image: .iconReceive) {}
                menuButton(title: "LOCATIONS", image: .iconInvoices) {}
                menuButton(title: "TRANSACTIONS", image: .iconBills) {}
            }
            .foregroundStyle(Color.finPrussianBlue)
            
        }
        .background(Color.finWhite)
        .padding(.horizontal, 15)
    }
    private func menuButton(title: LocalizedStringKey, image: ImageResource, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack {
                Image(image)
                Text(title)
                    .customFont(.custom(.demibold, 12))
            }
            .frame(maxWidth: .infinity, minHeight: 80)
            .background(Color.finWhite)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}

#Preview("Submenu stress test") {
    ScrollView {
        VStack(spacing: 30) {
            ForEach([260, 301, 350, 400], id: \.self) { width in
                VStack {
                    Text("Width: \(width)")

                    HomeSubmenuView()
                        .frame(width: CGFloat(width))
                }
            }
        }
    }
    .environment(\.locale, Locale(identifier: "ru"))
    .dynamicTypeSize(.accessibility1)
}
