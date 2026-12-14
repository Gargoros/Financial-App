//
//  StringOptional+Extension.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import Foundation

extension Optional where Wrapped == String {
    var _value: String? {
        get { return self }
        set { self = newValue }
    }
    
    public var value: String {
        get { return _value ?? "" }
        set { _value = newValue.isEmpty ? nil : newValue }
    }
}
