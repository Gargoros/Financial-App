//
//  HomeSubmenuView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct HomeSubmenuView: View {
    var body: some View {
        VStack(spacing: 0){
            HStack{
                Text("QUICK SERVICES")
                    .customFont(.custom(.bold, 20))
                    .padding(.horizontal, 2)
                    .foregroundStyle(Color.basePrussianBlue)
                Spacer()
            }
            Divider()
                .padding(.bottom, 10)
            HStack {
                Button {
                    // action
                } label: {
                    VStack{
                        Image(.iconSend)
                        Text("ADD NEW")
                            .customFont(.custom(.demibold, 12))
                    }
                    .frame(width: 75, height: 80)
                    .background(Color.white)
                    .cornerRadius(10)
                }
                Spacer()
                Button {
                    // action
                } label: {
                    VStack{
                        Image(.iconSend)
                        Text("CARDS")
                            .customFont(.custom(.demibold, 12))
                    }
                    .frame(width: 75, height: 80)
                    .background(Color.white)
                    .cornerRadius(10)
                }
                Spacer()
                Button {
                    // action
                } label: {
                    VStack{
                        Image(.iconInvoices)
                        Text("LOCATIONS")
                            .customFont(.custom(.demibold, 12))
                    }
                    .frame(width: 75, height: 80)
                    .background(Color.white)
                    .cornerRadius(10)
                }
                Spacer()
                Button {
                    // action
                } label: {
                    VStack{
                        Image(.iconBills)
                        Text("TRANSACTIONS")
                            .customFont(.custom(.demibold, 12))
                    }
                    .frame(width: 75, height: 80)
                    .background(Color.white)
                    .cornerRadius(10)
                }

            }
            .foregroundStyle(Color.basePrussianBlue)
            
        }
        .padding(.horizontal, 15)
        .background(Color.baseWhite)
    }
}

#Preview(traits: .fixedLayout(width: 600, height: 140)) {
    HomeSubmenuView()
}
