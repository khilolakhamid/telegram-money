//
//  Theme.swift
//  TelegramMoney
//
//  Design tokens and small layout helpers shared by every screen.
//  All sizes are iOS points measured from the reference screenshots (393 x 852 pt).
//

import SwiftUI

enum TG {
    static let blue        = Color(hex: 0x3B86F7)
    static let background  = Color(hex: 0xEFEFF3)
    static let secondary   = Color(hex: 0x8E8E92)
    static let footnote    = Color(hex: 0x6D6D72)
    static let separator   = Color(hex: 0xC8C7CB)
    static let chevron     = Color(hex: 0xBAB9BD)
    static let green       = Color(hex: 0x65C466)

    static let sideInset: CGFloat = 16
    static let cardRadius: CGFloat = 26
    static let rowHeight: CGFloat = 52
    static let hairline: CGFloat = 1 / 3
    static let navTop: CGFloat = 64               // top of the round buttons, from the top of the screen
    static let pageTop: CGFloat = 138             // first card of a grey page
}

extension Color {
    /// `Color(hex: 0x3B86F7)`
    init(hex: UInt32) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }
}

extension View {
    /// Places a Text so that its first baseline sits `y` pt below the top of the enclosing
    /// `ZStack(alignment: .top / .topLeading)`. Lets the layout match a screenshot baseline-for-baseline.
    func firstBaseline(at y: CGFloat) -> some View {
        alignmentGuide(.top) { $0[.firstTextBaseline] - y }
    }
}
