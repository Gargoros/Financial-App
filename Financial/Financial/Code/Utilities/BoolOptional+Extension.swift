//
//  BoolOptional+Extension.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import Foundation


extension Optional where Wrapped == Bool {
    var _value: Bool? {
        get { return self }
        set { self = newValue }
    }
    
    public var boolValue: Bool {
        get { return _value ?? false }
        set { _value = newValue }
    }
}
