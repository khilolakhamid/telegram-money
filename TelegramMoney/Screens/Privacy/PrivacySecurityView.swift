//
//  PrivacySecurityView.swift
//  TelegramMoney
//
//  Settings > Privacy and Security, with the new Money row after Gifts.
//

import SwiftUI

struct PrivacySecurityView: View {
    @ObservedObject var privacy: MoneyPrivacy
    let onBack: () -> Void
    let onOpen: (Route) -> Void

    @State private var isScrolled = false
    private static let space = "privacy"

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                RowGroup(items: Self.security, style: .privacyIcons)
                SectionFooter("Automatically delete messages for everyone after a period of time in all new chats you start.")
                RowGroup(items: [RowItem(title: "Login Email", leading: .icon(.loginEmail))], style: .privacyIcons)
                    .padding(.top, 23)
                SectionFooter("Change your email address for Telegram login codes.")

                SectionHeader("Privacy")
                RowGroup(items: privacyRows, style: .plain, onOpen: onOpen)
                SectionFooter("You can restrict which users are allowed to add you to groups and channels.")

                SectionHeader("Automatically delete my account")
                RowGroup(items: [RowItem(title: "If Away For", value: "1 month")], style: .plain)
                SectionFooter("If you do not come online at least once within this period, your account will be deleted along with all messages and contacts.")

                RowGroup(items: [RowItem(title: "Data Settings")], style: .plain).padding(.top, 23)
                SectionFooter("Control which of your data is stored in the cloud and used by Telegram to enable advanced features.")
                RowGroup(items: [RowItem(title: "Open Links in", value: "Telegram")], style: .plain).padding(.top, 23)
            }
            .padding(.horizontal, TG.sideInset)
            .padding(.top, TG.pageTop)
            .padding(.bottom, 55)
            .onGeometryChange(for: Bool.self) { $0.frame(in: .named(Self.space)).minY < -4 } action: { scrolled in
                withAnimation(.easeOut(duration: 0.2)) { isScrolled = scrolled }
            }
        }
        .scrollIndicators(.hidden)
        .overlay(alignment: .top) { TopBlur().opacity(isScrolled ? 1 : 0) }
        .overlay(alignment: .top) { PageBar(title: "Privacy and Security", onBack: onBack) }
        .coordinateSpace(.named(Self.space))
        .ignoresSafeArea()
        .background(TG.background.ignoresSafeArea())
    }

    private static let security: [RowItem] = [
        RowItem(title: "Blocked Users", leading: .icon(.blockedUsers), value: "2"),
        RowItem(title: "Passcode & Face ID", leading: .icon(.faceID), value: "Off"),
        RowItem(title: "Two-Step Verification", leading: .icon(.twoStep), value: "On"),
        RowItem(title: "Passkeys", leading: .icon(.passkeys), value: "Off"),
        RowItem(title: "Auto-Delete Messages", leading: .icon(.autoDelete), value: "Off"),
    ]

    /// Demo values: everything is open to everybody. Money shows what is chosen on its page.
    private var privacyRows: [RowItem] {
        let everybody = Audience.everybody.rawValue
        let before = ["Phone Number", "Last Seen & Online", "Profile Photos", "Bio", "Gifts"]
        let after = ["Birthday", "Saved Music", "Forwarded Messages", "Calls"]
        var rows = before.map { RowItem(title: $0, value: everybody) }
        rows.append(RowItem(title: "Money", value: privacy.senders.rawValue, route: .money))
        rows += after.map { RowItem(title: $0, value: everybody) }
        rows.append(RowItem(title: "Voice Messages", value: everybody, isPremium: true))
        rows.append(RowItem(title: "Messages", value: everybody, isPremium: true))
        rows.append(RowItem(title: "Invites", value: everybody))
        return rows
    }
}

#Preview { PrivacySecurityView(privacy: MoneyPrivacy(), onBack: {}, onOpen: { _ in }) }
