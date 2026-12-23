//
//  ProfileView.swift
//  TelegramMoney
//
//  The profile: blue hero with orbiting gift bubbles, the balance button, phone number, tabs and posts.
//  When the balance is hidden in Privacy and Security > Money, the button goes and everything below moves up.
//

import SwiftUI

struct ProfileView: View {
    let profile: Profile
    @ObservedObject var privacy: MoneyPrivacy
    let onBack: () -> Void

    @State private var tab: ProfileTabs.Tab = .posts
    private static let balanceSpace: CGFloat = 34      // what the page moves up by without the balance

    private var fadeShift: CGFloat { privacy.showsBalanceInProfile ? 0 : Self.balanceSpace }

    var body: some View {
        ScrollView {
            ZStack(alignment: .top) {
                ProfileHero(fadeShift: fadeShift)
                HeroBubbles(layer: .back, profile: profile, fadeShift: fadeShift)
                ProfileIdentity.avatar()
                    .accessibilityLabel("\(profile.name)'s photo")
                HeroBubbles(layer: .front, profile: profile, fadeShift: fadeShift)
                ProfileIdentity(profile: profile)
                if privacy.showsBalanceInProfile {
                    BalanceButton(balance: profile.balance).padding(.top, 277.8)
                }
                content.padding(.top, 338.3 - fadeShift)
            }
            .frame(maxWidth: .infinity)
        }
        .scrollIndicators(.hidden)
        .scrollBounceBehavior(.basedOnSize)            // everything fits on a 6.1-inch screen
        .overlay(alignment: .top) { buttons }
        .ignoresSafeArea()
        .background(TG.background.ignoresSafeArea())
    }

    private var content: some View {
        VStack(spacing: 0) {
            phoneCard                                  // y 338 ... 402
            ProfileTabs(selection: $tab).padding(.top, 34)
            if tab == .posts {
                AlbumRow().padding(.top, 17)
                PostsGrid(posts: profile.posts).padding(.top, 16)
            }
        }
        .padding(.bottom, 34)
    }

    private var phoneCard: some View {
        ZStack(alignment: .topLeading) {
            Text("mobile")
                .font(.system(size: 15))
                .foregroundStyle(TG.secondary)
                .firstBaseline(at: 25.7)
            Text(profile.phone)
                .font(.system(size: 17))
                .foregroundStyle(.black)
                .firstBaseline(at: 48)
        }
        .padding(.leading, 16.3)
        .frame(maxWidth: .infinity, minHeight: 64, maxHeight: 64, alignment: .topLeading)
        .cardBackground()
        .padding(.horizontal, TG.sideInset)
    }

    private var buttons: some View {
        HStack(spacing: 12) {
            BackButton(action: onBack)
            Spacer()
            GlassButton {
                Image("AddStory").resizable().frame(width: 31, height: 31)
            }
            .accessibilityLabel("Add story")
            EditButton()
        }
        .padding(.horizontal, TG.sideInset)
        .padding(.top, TG.navTop)
    }
}

#Preview { ProfileView(profile: Profile(), privacy: MoneyPrivacy(), onBack: {}) }
