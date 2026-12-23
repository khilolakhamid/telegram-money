//
//  GlassButton.swift
//  TelegramMoney
//
//  Liquid-glass capsules: the round navigation buttons and the balance button.
//

import SwiftUI

/// Pale fill, bright rim at the top and bottom and a thin outline. `onHero` is the blue-header look,
/// otherwise the white glass of the grey pages.
struct GlassCapsule: View {
    var onHero = true

    var body: some View {
        Capsule()
            .fill(onHero ? Color(hex: 0xC8E4FF).opacity(0.27) : .white.opacity(0.85))
            .overlay {
                Capsule().strokeBorder(LinearGradient(stops: [
                    .init(color: rim, location: 0), .init(color: rim.opacity(0.25), location: 0.3),
                    .init(color: rim.opacity(0.25), location: 0.7), .init(color: rim, location: 1),
                ], startPoint: .top, endPoint: .bottom), lineWidth: 1)
            }
            .overlay {
                Capsule().stroke(onHero ? Color(hex: 0x18488C).opacity(0.6) : .black.opacity(0.2), lineWidth: 0.5)
            }
            .shadow(color: .black.opacity(onHero ? 0.03 : 0.05), radius: 6, y: 3)
    }

    private var rim: Color { onHero ? Color(hex: 0x9EEEFF).opacity(0.85) : .white }
}

struct GlassButton<Label: View>: View {
    var width: CGFloat = 44
    var onHero = true
    var action: () -> Void = {}
    @ViewBuilder let label: Label

    var body: some View {
        Button(action: action) {
            label
                .foregroundStyle(onHero ? .white : .black)
                .frame(width: width, height: 44)
                .background { GlassCapsule(onHero: onHero) }
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

struct BackButton: View {
    var onHero = true
    let action: () -> Void

    var body: some View {
        GlassButton(onHero: onHero, action: action) {
            Image("Back").resizable().frame(width: 22.4, height: 22.4).offset(x: -3)
        }
        .accessibilityLabel("Back")
    }
}

struct EditButton: View {
    var onHero = true

    var body: some View {
        GlassButton(width: 55, onHero: onHero) {
            Text("Edit").font(.system(size: 17, weight: .medium))
        }
    }
}
