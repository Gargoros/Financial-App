//
//  HomeHeaderView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct HomeHeaderView: View {
    
    @EnvironmentObject var account: Account
    @ScaledMetric(relativeTo: .body)
    private var avatarSize: CGFloat = 50
    
    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 0) {
                Text(account.fullName)
                    .customFont(.custom(.bold, 24))
                    .lineLimit(2)
                    .minimumScaleFactor(0.5)
                Text("Welcome to your favorite app.")
                    .customFont(.custom(.demibold, 16))
            }
            .foregroundStyle(Color.finPrussianBlue)
            Spacer()
            Image(.avatar)
                .resizable()
                .scaledToFit()
                .frame(
                    width: min(avatarSize, 60),
                    height: min(avatarSize, 60)
                )
        }
        .padding(.horizontal, 16)
    }
}

#Preview("Header stress test") {
    ScrollView {
        VStack(spacing: 30) {
            ForEach([260, 301, 350, 400], id: \.self) { width in
                VStack {
                    Text("Width: \(width)")

                    HomeHeaderView()
                        .frame(width: CGFloat(width))
                        .background(Color.finLightGray)
                }
            }
        }
    }
    .environmentObject(MockAccountPreviewService.creditAccount)
    .environment(\.locale, Locale(identifier: "ru"))
    .dynamicTypeSize(.accessibility1)
}
