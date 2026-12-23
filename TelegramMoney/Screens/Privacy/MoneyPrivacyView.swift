//
//  MoneyPrivacyView.swift
//  TelegramMoney
//
//  Privacy and Security > Money: show or hide the balance on the profile, who can send money, exceptions.
//

import SwiftUI

struct MoneyPrivacyView: View {
    @ObservedObject var privacy: MoneyPrivacy
    let onBack: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                ToggleRow(title: "Show Balance in Profile", isOn: $privacy.showsBalanceInProfile)
                SectionFooter(Text("Display your ") + Text(Image("GramInline")).baselineOffset(-1.4)
                              + Text(" Money balance on your profile page for everyone who opens it."))

                SectionHeader("Who can send me money")
                AudienceList(selection: $privacy.senders)
                SectionFooter("Choose who can send money to you in chats and from your profile page.")

                SectionHeader("Exceptions")
                RowGroup(items: exceptions, style: .plain)
                SectionFooter("Add people or whole groups here to override the setting above.")
            }
            .padding(.horizontal, TG.sideInset)
            .padding(.top, TG.pageTop)
            .padding(.bottom, 55)
        }
        .scrollIndicators(.hidden)
        .overlay(alignment: .top) { PageBar(title: "Money", onBack: onBack) }
        .ignoresSafeArea()
        .background(TG.background.ignoresSafeArea())
    }

    private var exceptions: [RowItem] {
        var rows: [RowItem] = []
        if privacy.senders.allowsAlwaysAllow { rows.append(RowItem(title: "Always Allow", value: "Add Users")) }
        if privacy.senders.allowsNeverAllow { rows.append(RowItem(title: "Never Allow", value: "Add Users")) }
        return rows
    }
}

#Preview { MoneyPrivacyView(privacy: MoneyPrivacy(), onBack: {}) }
