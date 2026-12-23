//
//  RowIcon.swift
//  TelegramMoney
//
//  Icons of the Settings and Privacy rows: a white glyph on a 30-pt gradient tile, or a plain blue glyph.
//  Glyph sizes and offsets (from the tile centre) are measured from the reference screenshots.
//

import SwiftUI

struct RowIcon {
    let asset: String
    let size: CGSize
    var offset: CGSize = .zero
    var tile: Tile?

    enum Tile {
        case red, blue, green, violet, orange, sky, grey, purple, yellow

        var colors: [Color] {
            switch self {
            case .red:    return [Color(hex: 0xEE7565), Color(hex: 0xEC5747)]
            case .blue:   return [Color(hex: 0x5DA4F8), Color(hex: 0x3D84F7)]
            case .green:  return [Color(hex: 0x86E588), Color(hex: 0x67C668)]
            case .violet: return [Color(hex: 0x807EF7), Color(hex: 0x605EE0)]
            case .orange: return [Color(hex: 0xF6C45D), Color(hex: 0xF2A53E)]
            case .sky:    return [Color(hex: 0x7BCDFB), Color(hex: 0x5BADE3)]
            case .grey:   return [Color(hex: 0xB0B0B4), Color(hex: 0x909095)]
            case .purple: return [Color(hex: 0xC579F8), Color(hex: 0xA559D9)]
            case .yellow: return [Color(hex: 0xFDF068), Color(hex: 0xF8D048)]
            }
        }
    }

    init(_ asset: String, _ width: CGFloat, _ height: CGFloat, dx: CGFloat = 0, dy: CGFloat = 0, tile: Tile? = nil) {
        self.asset = asset
        self.size = CGSize(width: width, height: height)
        self.offset = CGSize(width: dx, height: dy)
        self.tile = tile
    }
}

extension RowIcon {
    // Settings
    static let emojiStatus   = RowIcon("EmojiStatus", 26.9, 26.9, dx: 1.2, dy: 1.2)
    static let profileColor  = RowIcon("ProfileColor", 23.9, 25, dx: 1, dy: 1.5)
    static let profilePhoto  = RowIcon("ProfilePhoto", 26.1, 22.8, dx: -1.1, dy: 0.5)
    static let myProfile     = RowIcon("MyProfile", 20, 20, tile: .red)
    static let savedMessages = RowIcon("SavedMessages", 16, 18.5, tile: .blue)
    static let recentCalls   = RowIcon("RecentCalls", 18, 19.8, tile: .green)
    static let contacts      = RowIcon("Contacts", 21.8, 15.8, dx: 0.3, tile: .violet)
    static let devices       = RowIcon("Devices", 30, 30, tile: .orange)
    static let chatFolders   = RowIcon("ChatFolders", 18, 15.5, tile: .sky)
    static let notifications = RowIcon("Notifications", 17.6, 19.3, dx: 0.2, tile: .red)
    static let privacy       = RowIcon("Lock", 16, 22, tile: .grey)
    static let dataStorage   = RowIcon("DataStorage", 18, 18, tile: .green)
    static let appearance    = RowIcon("Appearance", 20, 20, tile: .sky)
    static let powerSaving   = RowIcon("PowerSaving", 22, 11.8, dx: 0.2, tile: .orange)
    static let language      = RowIcon("Language", 20, 20, tile: .purple)
    static let askQuestion   = RowIcon("AskQuestion", 20, 18.5, dy: 0.5, tile: .orange)
    static let faq           = RowIcon("FAQ", 20, 20, tile: .sky)
    static let features      = RowIcon("Features", 14, 20, tile: .yellow)
    // Privacy and Security
    static let blockedUsers  = RowIcon("BlockedUsers", 19, 19, tile: .red)
    static let faceID        = RowIcon("FaceID", 20, 20, tile: .green)
    static let twoStep       = RowIcon("Lock", 16, 22, tile: .orange)
    static let passkeys      = RowIcon("Passkeys", 19, 19, dx: 0.5, dy: -0.5, tile: .violet)
    static let autoDelete    = RowIcon("AutoDelete", 30, 30, tile: .purple)
    static let loginEmail    = RowIcon("LoginEmail", 20, 20, tile: .violet)
}

struct RowIconView: View {
    let icon: RowIcon

    var body: some View {
        ZStack {
            if let tile = icon.tile {
                RoundedRectangle(cornerRadius: 8.4, style: .continuous)
                    .fill(LinearGradient(colors: tile.colors, startPoint: .top, endPoint: .bottom))
                    .overlay {
                        RoundedRectangle(cornerRadius: 8.4, style: .continuous)
                            .strokeBorder(.white.opacity(0.28), lineWidth: 0.6)
                    }
            }
            Image(icon.asset)
                .resizable()
                .frame(width: icon.size.width, height: icon.size.height)
                .offset(icon.offset)
                .foregroundStyle(icon.tile == nil ? TG.blue : .white)
        }
        .frame(width: 30, height: 30)
    }
}

/// The Gram mark: a gem with a sparkle. Blue in lists, translucent white on the glass balance button.
struct GramMark: View {
    var onGlass = false

    var body: some View {
        ZStack {
            Image("GramBody").resizable()
                .foregroundStyle(onGlass
                    ? AnyShapeStyle(.white.opacity(0.42))
                    : AnyShapeStyle(LinearGradient(colors: [Color(hex: 0x58A6F8), Color(hex: 0x3A82F7)],
                                                   startPoint: .top, endPoint: .bottom)))
            Image("GramSparkle").resizable().foregroundStyle(.white)
        }
        .aspectRatio(95 / 81, contentMode: .fit)
        .accessibilityHidden(true)
    }
}
