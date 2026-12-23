//
//  SettingsTabBar.swift
//  TelegramMoney
//
//  Glass tab bar: 352 x 62 pt capsule with the Settings tab selected. The other tabs have no screens yet.
//

import SwiftUI

struct SettingsTabBar: View {
    private struct Tab { let title: String; let icon: String; let size: CGSize; let centre: CGFloat }
    private static let tabs = [
        Tab(title: "Calls", icon: "TabCalls", size: CGSize(width: 22, height: 22), centre: 51.3),
        Tab(title: "News", icon: "TabNews", size: CGSize(width: 22.4, height: 21.2), centre: 133.2),
        Tab(title: "Chats", icon: "TabChats", size: CGSize(width: 27.4, height: 24.1), centre: 216.1),
    ]
    private static let itemSize = CGSize(width: 95.3, height: 54)

    var body: some View {
        ZStack {
            ForEach(Self.tabs, id: \.title) { tab in
                Button {} label: {
                    item(tab.title) {
                        Image(tab.icon).resizable().frame(width: tab.size.width, height: tab.size.height)
                    }
                    .foregroundStyle(.black)
                }
                .buttonStyle(.plain)
                .position(x: tab.centre, y: 31)
            }
            item("Settings") {
                Image("Avatar").resizable().scaledToFill().frame(width: 25, height: 25).clipShape(Circle())
            }
            .foregroundStyle(TG.blue)
            .background(.black.opacity(0.075), in: Capsule())
            .position(x: 298.9, y: 31)
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits([.isButton, .isSelected])
        }
        .frame(width: 351.7, height: 62)
        .background {
            Capsule()
                .fill(.ultraThinMaterial)
                .environment(\.colorScheme, .light)
                .overlay(Capsule().fill(.white.opacity(0.55)))
                .overlay(Capsule().strokeBorder(.white, lineWidth: 1))
                .overlay(Capsule().stroke(.black.opacity(0.25), lineWidth: TG.hairline))
                .shadow(color: .black.opacity(0.06), radius: 10, y: 6)
        }
        .padding(.bottom, 21)
        .frame(maxWidth: .infinity)
        .background(alignment: .bottom) {        // rows fade out under the bar
            LinearGradient(colors: [Color(hex: 0xF3F3F7).opacity(0), Color(hex: 0xF3F3F7).opacity(0.8)],
                           startPoint: .top, endPoint: .bottom)
                .frame(height: 96)
                .allowsHitTesting(false)
        }
    }

    private func item(_ title: String, @ViewBuilder icon: () -> some View) -> some View {
        ZStack {
            icon().position(x: Self.itemSize.width / 2, y: 20.2)
            Text(title).font(.system(size: 10, weight: .semibold)).position(x: Self.itemSize.width / 2, y: 41.7)
        }
        .frame(width: Self.itemSize.width, height: Self.itemSize.height)
        .contentShape(Capsule())
    }
}
