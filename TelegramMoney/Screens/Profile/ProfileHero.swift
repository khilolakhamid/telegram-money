//
//  ProfileHero.swift
//  TelegramMoney
//
//  Blue gradient of the profile with the snowflake pattern; it fades into the page grey under the first card.
//

import SwiftUI

struct ProfileHero: View {
    static let height: CGFloat = 440
    static let avatarSize: CGFloat = 120
    static let avatarCentreY: CGFloat = 136
    static let nameBaseline: CGFloat = 231
    static let statusBaseline: CGFloat = 257.4

    /// The gradient moves up together with the first card when the balance is hidden.
    var fadeShift: CGFloat = 0

    /// y in points from the top of the screen, colour: sampled from the reference screenshot.
    private static let stops: [(y: CGFloat, hex: UInt32)] = [
        (0, 0x5DA6D4), (32.3, 0x5CA2D4), (64.6, 0x5A9FD4), (96.8, 0x599CD4), (129.1, 0x5799D3), (161.4, 0x5595D3),
        (193.7, 0x5392D3), (226, 0x528FD3), (258.2, 0x518BD3), (290.5, 0x4F88D3), (306.7, 0x5088D3), (313.3, 0x5089D3),
        (320, 0x538AD4), (326.7, 0x558BD4), (333.3, 0x5B8FD5), (340, 0x6293D7), (346.7, 0x6B9AD8), (353.3, 0x78A2DB),
        (360, 0x87ACDF), (366.7, 0x99B8E2), (373.3, 0xAAC3E6), (380, 0xBACEE9), (386.7, 0xCAD7EC), (393.3, 0xD5DEEE),
        (400, 0xDFE4F0), (406.7, 0xE6E9F2), (413.3, 0xEAEBF2), (420, 0xECEDF3), (426.7, 0xEEEEF3), (440, 0xEFEFF3),
    ]

    /// dx from the centre, y, size, opacity.
    private static let pattern: [Snowflake] = [
        .init(1.5, -1, 18.9, 0.088), .init(0, 54.2, 25.2, 0.22), .init(54.8, 40.8, 19.9, 0.155), .init(-55, 40.8, 18.6, 0.155),
        .init(-119.5, 67.2, 18.9, 0.111), .init(119.5, 67.2, 18.9, 0.111), .init(-71, 95.2, 22.8, 0.246), .init(71.2, 95, 18.9, 0.246),
        .init(166, 136, 24.9, 0.058), .init(-166, 136, 22.8, 0.058), .init(110, 136.2, 20.7, 0.185), .init(-110, 136, 19.9, 0.185),
        .init(-71, 177.2, 26.2, 0.231), .init(71.2, 177, 25.2, 0.231), .init(-119.5, 205, 23.1, 0.113), .init(119.5, 205, 21, 0.102),
        .init(0, 218, 19.9, 0.186), .init(-54.3, 231.6, 24.9, 0.157), .init(55, 231.3, 20.7, 0.157),
    ]

    var body: some View {
        ZStack(alignment: .top) {
            LinearGradient(stops: Self.stops.map { .init(color: Color(hex: $0.hex), location: $0.y / Self.height) },
                           startPoint: .top, endPoint: .bottom)
                .frame(height: Self.height)
                .offset(y: -fadeShift)
            SnowflakePattern(flakes: Self.pattern)
        }
        .frame(height: Self.height, alignment: .top)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// Avatar, name and status in screen coordinates. The profile shows it once; the bubbles use a second,
/// still copy, so the glass can bend it.
struct ProfileIdentity: View {
    let profile: Profile
    var isStill = false

    static func avatar() -> some View {
        Image("Avatar")
            .resizable()
            .scaledToFill()
            .frame(width: ProfileHero.avatarSize, height: ProfileHero.avatarSize)
            .clipShape(Circle())
            .padding(.top, ProfileHero.avatarCentreY - ProfileHero.avatarSize / 2)
    }

    var body: some View {
        ZStack(alignment: .top) {
            HStack(spacing: 7) {
                Text(profile.name)
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(.white)
                if isStill { Color.clear.frame(width: 27, height: 27) } else { EmojiStatus() }
            }
            .firstBaseline(at: ProfileHero.nameBaseline)

            HStack(spacing: 7.5) {
                Image("LevelBadge")
                    .resizable()
                    .frame(width: 17, height: 17)
                    .foregroundStyle(.white)
                    .accessibilityLabel("Level 5")
                Text(profile.status)
                    .font(.system(size: 17))
                    .foregroundStyle(Color(hex: 0xE2F1FF).opacity(0.72))
            }
            .firstBaseline(at: ProfileHero.statusBaseline)
        }
        .frame(maxWidth: .infinity, alignment: .top)
    }
}
