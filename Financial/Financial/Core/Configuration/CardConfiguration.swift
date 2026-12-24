//
//  CardConfiguration.swift
//  Financial
//
//  Created by Mikhail Zhachko on 23/12/2026.
//

import UIKit

enum CardConfiguration {
    static let accountTypes: [AccountType] = [.debit, .creditcard]
    static let selectorLogos: [String] = ["mc-logo-selector", "visa-logo-selector", "am-logo-selector"]
    static let cardLogos: [String] = ["mc-logo-selector", "visa-logo", "am-logo"]
    static let uiColors: [UIColor] = [.finEndeavourBlue, .finHokiBlue, .black, .red, .systemPink, .purple, .gray]
}
