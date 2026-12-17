////
////  Palette+Color.swift
////  Financial
////
////  Created by Mikhail Zhachko on 14/12/2026.
////
//
//import SwiftUI
//
//extension Color {
//    static let basePrussianBlue = Color("FinPrussianBlue")
//    static let baseRockBlue = Color("FinRockBlue")
//    static let baseEndeavourBlue = Color("FinEndeavourBlue")
//    static let baseDustyGray = Color("FinDustyGray")
//    static let baseGreen = Color("FinJungleGreen")
//    static let baseHokiBlue = Color("FinHokiBlue")
//    static let baseWhite = Color("FinAquaHaze")
//    static let baseLightWhite = Color("FinWhite")
//    static let baseMediumGray = Color("FinMediumGray")
//}
//
//extension UIColor {
//    static let baseDustyGray = Color(named: "FinDustyGray")
//    static let basePrussianBlue = Color(named: "FinPrussianBlue")
//    static let baseRockBlue = Color(named: "FinRockBlue")
//    static let baseEndeavourBlue = Color(named: "FinEndeavourBlue")
//    static let baseGreen = Color(named: "FinJungleGreen")
//    static let baseHokiBlue = Color(named: "FinHokiBlue")
//    static let baseWhite = Color(named: "FinAquaHaze")
//    static let baseLightWhite = Color(named: "FinWhite")
//    static let baseMediumGray = Color(named: "FinMediumGray")
//
//    private static func Color(named key: String) -> UIColor {
//       if let color = UIColor(named: key, in: .main, compatibleWith: nil) {
//           return color
//       }
//
//       return .black
//    }
//    
//    convenience init(hexString: String) {
//        let hexString = hexString.trimmingCharacters(in: .whitespacesAndNewlines)
//        let scanner = Scanner(string: hexString)
//
//        if hexString.hasPrefix("#") {
////            scanner.scanLocation = scanner.scanLocation + 1
////            scanner.string.index(after: scanner.currentIndex)
//            scanner.currentIndex = scanner.string.index(after: scanner.string.startIndex)
//        }
//
//        var color: UInt64 = 0
//        scanner.scanHexInt64(&color)
//
//        let mask = 0x000000FF
//        let r = Int(color >> 16) & mask
//        let g = Int(color >> 8) & mask
//        let b = Int(color) & mask
//
//        let red   = CGFloat(r) / 255.0
//        let green = CGFloat(g) / 255.0
//        let blue  = CGFloat(b) / 255.0
//
//        self.init(red: red, green: green, blue: blue, alpha: 1)
//    }
//
//    var hexString: String {
//
//        var r: CGFloat = 0
//        var g: CGFloat = 0
//        var b: CGFloat = 0
//        var a: CGFloat = 0
//
//        getRed(&r, green: &g, blue: &b, alpha: &a)
//
//        let rgb: Int = (Int)(r * 255) << 16 | (Int)(g * 255) << 8 | (Int)(b * 255) << 0
//
//        return String(format: "#%06x", rgb)
//    }
//}
//
//
