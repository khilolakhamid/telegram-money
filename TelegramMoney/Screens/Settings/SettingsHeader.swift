//
//  SettingsHeader.swift
//  TelegramMoney
//
//  The blue header of Settings: radial gradient, snowflake pattern, floating gifts, level and phone number.
//  The avatar, the name and the buttons are drawn by SettingsView, because they stay on screen.
//

import SwiftUI

struct SettingsHeader: View {
    static let height: CGFloat = 269
    static let edge = Color(hex: 0x4F88D3)

    let profile: Profile
    let progress: CGFloat                        // 0...1: the gifts fade and close in on the avatar
    let subtitleOpacity: Double

    /// dx from the centre, y, size, opacity.
    private static let pattern: [Snowflake] = [
        .init(-53.2, 36, 17.9, 0.13), .init(46.3, 36, 19.4, 0.13), .init(-3.2, 51, 24.2, 0.17), .init(-114.2, 59, 17.9, 0.09),
        .init(107.5, 59, 17.9, 0.09), .init(-65.5, 87, 22.6, 0.2), .init(58.8, 87, 18.4, 0.2), .init(-159.5, 122.7, 22.1, 0.06),
        .init(-103.5, 123, 19.4, 0.15), .init(96.5, 123, 19.4, 0.15), .init(153.5, 122.7, 22.1, 0.06), .init(-65.5, 159, 25.2, 0.2),
        .init(58.8, 159, 25.2, 0.2), .init(-114.8, 187, 22.1, 0.09), .init(107.5, 187, 19.4, 0.09), .init(-53.5, 211, 24.9, 0.11),
        .init(45.5, 209.5, 20.7, 0.11), .init(-3.2, 195, 18.9, 0.14),
    ]

    var body: some View {
        ZStack(alignment: .top) {
            Self.edge
            // light behind the avatar; an ellipse, wider than it is tall
            RadialGradient(colors: [Color(hex: 0x61ABD7), Self.edge], center: .center, startRadius: 0, endRadius: 124)
                .frame(width: 248, height: 248)
                .scaleEffect(x: 200 / 124, y: 1)
                .offset(y: 126 - 124)
            SnowflakePattern(flakes: Self.pattern)
            FloatingGifts()
                .scaleEffect(1 - 0.55 * progress, anchor: UnitPoint(x: 0.5, y: 126 / Self.height))
                .opacity(1 - Double(progress))
            HStack(spacing: 4) {
                Image("LevelBadge").resizable().frame(width: 21, height: 21).foregroundStyle(.white)
                    .accessibilityLabel("Level 5")
                Text(profile.phone).font(.system(size: 17)).foregroundStyle(Color(hex: 0xC9E4FB))
            }
            .firstBaseline(at: 235)
            .opacity(subtitleOpacity)
        }
        .frame(height: Self.height)
        .clipped()
        .background(alignment: .bottom) {        // blue above the header when the page is pulled down
            Self.edge.frame(height: Self.height + 600)
        }
    }
}
