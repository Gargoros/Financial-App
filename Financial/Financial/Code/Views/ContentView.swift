//
//  ContentView.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var model: CreateAccountViewModel
    
    var body: some View {
        ZStack {
            CreateAccountView()
            if model.hasAccouns() {
                AccountListView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(CreateAccountViewModel())
}
