//
//  IntOptional+Extension.swift
//  Financial
//
//  Created by Mikhail Zhachko on 14/12/2026.
//

import Foundation

extension Optional where Wrapped == Int {
    var _value: Int? {
        get { return self }
        set { self = newValue }
    }
    
    public var intValue: Int {
        get { return _value ?? 0 }
        set { _value = newValue }
    }
}
