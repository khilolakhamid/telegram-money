//
//  PageBar.swift
//  TelegramMoney
//
//  Bar of the grey pages (back button and title) and the blur that hides rows scrolling under a bar.
//

import SwiftUI

struct PageBar: View {
    let title: String
    let onBack: () -> Void

    var body: some View {
        ZStack {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(.black)
            HStack {
                BackButton(onHero: false, action: onBack)
                Spacer()
            }
        }
        .padding(.horizontal, TG.sideInset)
        .padding(.top, TG.navTop)
    }
}

struct TopBlur: View {
    var body: some View {
        Rectangle()
            .fill(.ultraThinMaterial)
            .environment(\.colorScheme, .light)
            .overlay(Color(hex: 0xF4F4F7).opacity(0.55))
            .frame(height: 128)
            .mask(LinearGradient(stops: [.init(color: .black, location: 0.7), .init(color: .clear, location: 1)],
                                 startPoint: .top, endPoint: .bottom))
            .allowsHitTesting(false)
    }
}
