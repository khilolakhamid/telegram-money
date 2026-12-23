//
//  SettingsView.swift
//  TelegramMoney
//
//  Settings: a blue header that collapses while scrolling, the option rows and the glass tab bar.
//

import SwiftUI

struct SettingsView: View {
    let profile: Profile
    @Binding var isCollapsed: Bool               // the header has scrolled away: dark icons, blurred bar
    let onOpen: (Route) -> Void

    @State private var scroll: CGFloat = 0       // how far the page is scrolled, in points
    private static let space = "settings"

    /// 0 at rest, 1 when the avatar has reached the Dynamic Island.
    private var avatarProgress: CGFloat { min(max(scroll / 97, 0), 1) }
    private var avatarOpacity: Double { avatarProgress < 0.75 ? 1 : 1 - Double(avatarProgress - 0.75) * 4 }
    /// 0 at rest, 1 when the name has settled between the buttons.
    private var nameProgress: CGFloat { min(max(scroll / 116, 0), 1) }

    /// The phone number fades out first.
    private var subtitleOpacity: Double { Double(1 - min(max(scroll / 70, 0), 1)) }

    var body: some View {
        ZStack(alignment: .top) {
            page
            avatar
            TopBlur().opacity(isCollapsed ? 1 : 0)
            name
            buttons
        }
        .overlay(alignment: .bottom) { SettingsTabBar() }
        .coordinateSpace(.named(Self.space))
        .ignoresSafeArea()
        .background(TG.background.ignoresSafeArea())
    }

    private var page: some View {
        ScrollView {
            VStack(spacing: 0) {
                SettingsHeader(profile: profile, progress: avatarProgress, subtitleOpacity: subtitleOpacity)
                rows
            }
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.frame(in: .named(Self.space)).minY
            } action: { top in
                pageMoved(to: -top)
            }
        }
        .scrollIndicators(.hidden)
    }

    private func pageMoved(to offset: CGFloat) {
        scroll = offset
        let collapsed = offset > 172
        guard collapsed != isCollapsed else { return }
        withAnimation(.easeInOut(duration: 0.25)) { isCollapsed = collapsed }
    }

    // MARK: Header parts that stay on screen

    /// Shrinks and slides up into the island.
    private var avatar: some View {
        Image("Avatar")
            .resizable()
            .scaledToFill()
            .frame(width: 100, height: 100)
            .clipShape(Circle())
            .scaleEffect(1 - 0.72 * avatarProgress)
            .opacity(avatarOpacity)
            .padding(.top, 76)
            .offset(y: -min(scroll, 97))
            .allowsHitTesting(false)
            .accessibilityLabel("\(profile.name)'s photo")
    }

    /// Moves up with the page, shrinks from 28 to 17 pt and stops between the buttons.
    private var name: some View {
        HStack(spacing: 7) {
            Text(profile.name)
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(isCollapsed ? .black : .white)
            EmojiStatus()
        }
        .frame(height: 34)
        .scaleEffect(1 - 0.393 * nameProgress)
        .offset(y: max(85.9, 201.8 - scroll) - 17)
        .allowsHitTesting(false)
    }

    private var buttons: some View {
        HStack(spacing: 12) {
            GlassButton(onHero: !isCollapsed) {
                Image("QR").resizable().frame(width: 20, height: 20)
            }
            .accessibilityLabel("QR code")
            Spacer()
            GlassButton(onHero: !isCollapsed) {
                Image("Search").resizable().frame(width: 22, height: 22)
            }
            .accessibilityLabel("Search")
            EditButton(onHero: !isCollapsed)
        }
        .padding(.horizontal, TG.sideInset)
        .padding(.top, TG.navTop)
    }

    // MARK: Rows

    private var rows: some View {
        VStack(spacing: 24) {
            RowGroup(items: Self.profileActions)
            RowGroup(items: [RowItem(title: "My Profile", leading: .icon(.myProfile), route: .profile)], onOpen: onOpen)
            RowGroup(items: [moneyRow])
            RowGroup(items: Self.chats)
            RowGroup(items: Self.preferences, onOpen: onOpen)
            RowGroup(items: Self.help)
        }
        .padding(.horizontal, TG.sideInset)
        .padding(.top, 16)
        .padding(.bottom, 107)                   // the last card ends 24 pt above the tab bar
    }

    private var moneyRow: RowItem {
        let amount = Grams.parts(profile.balance)
        return RowItem(title: "Money", leading: .gram, value: amount.whole, valueFraction: amount.fraction, isNew: true)
    }

    private static let profileActions: [RowItem] = [
        RowItem(title: "Change Emoji Status", leading: .icon(.emojiStatus), isAction: true),
        RowItem(title: "Change Profile Color", leading: .icon(.profileColor), isAction: true),
        RowItem(title: "Set Profile Photo", leading: .icon(.profilePhoto), isAction: true),
    ]

    private static let chats: [RowItem] = [
        RowItem(title: "Saved Messages", leading: .icon(.savedMessages)),
        RowItem(title: "Recent Calls", leading: .icon(.recentCalls)),
        RowItem(title: "Contacts", leading: .icon(.contacts)),
        RowItem(title: "Devices", leading: .icon(.devices), value: "2"),
        RowItem(title: "Chat Folders", leading: .icon(.chatFolders)),
    ]

    private static let preferences: [RowItem] = [
        RowItem(title: "Notifications and Sounds", leading: .icon(.notifications)),
        RowItem(title: "Privacy and Security", leading: .icon(.privacy), route: .privacySecurity),
        RowItem(title: "Data and Storage", leading: .icon(.dataStorage)),
        RowItem(title: "Appearance", leading: .icon(.appearance)),
        RowItem(title: "Power Saving", leading: .icon(.powerSaving), value: "Off"),
        RowItem(title: "Language", leading: .icon(.language), value: "English"),
    ]

    private static let help: [RowItem] = [
        RowItem(title: "Ask a Question", leading: .icon(.askQuestion)),
        RowItem(title: "Telegram FAQ", leading: .icon(.faq)),
        RowItem(title: "Telegram Features", leading: .icon(.features)),
    ]
}

#Preview { SettingsView(profile: Profile(), isCollapsed: .constant(false), onOpen: { _ in }) }
