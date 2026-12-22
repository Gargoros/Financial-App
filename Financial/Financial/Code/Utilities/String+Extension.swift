//
//  String+Extension.swift
//  Financial
//
//  Created by Mikhail Zhachko on 22/12/2026.
//

import Foundation

extension String {
    var maskedNumber: String {
        guard count >= 4 else {
            return "**** **** **** ****"
        }
        let lastFour = suffix(4)
        return "**** **** **** \(lastFour)"
    }
}
