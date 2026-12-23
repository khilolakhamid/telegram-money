//
//  FloatingGifts.swift
//  TelegramMoney
//
//  The six gifts around the Settings avatar: soft light, a slow float up and down, twinkling stars.
//

import SwiftUI

struct FloatingGifts: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private struct Gift { let sticker: String; let dx: CGFloat; let y: CGFloat; let size: CGFloat }
    /// Places from the reference screenshot: dx from the centre, y from the top of the screen.
    private static let gifts = [
        Gift(sticker: "CanePink", dx: -88.5, y: 104, size: 33), Gift(sticker: "CaneRainbow", dx: 79.5, y: 115, size: 36),
        Gift(sticker: "CaneSilver", dx: 133, y: 118, size: 31), Gift(sticker: "CaneStar", dx: -83.5, y: 167, size: 31),
        Gift(sticker: "CaneGreen", dx: 68, y: 157, size: 31), Gift(sticker: "CaneBlue", dx: -134, y: 184, size: 32),
    ]
    private static let starsPerGift = 9

    var body: some View {
        GeometryReader { geo in
            let cx = geo.size.width / 2
            TimelineView(.animation(paused: reduceMotion)) { context in
                let t = reduceMotion ? 1 : context.date.timeIntervalSinceReferenceDate
                ZStack {
                    Canvas { canvas, _ in
                        for gift in Self.gifts { Self.drawGlow(at: CGPoint(x: cx + gift.dx, y: gift.y), in: &canvas) }
                    }
                    ForEach(Self.gifts.indices, id: \.self) { i in
                        let gift = Self.gifts[i]
                        StillSticker(name: gift.sticker, size: gift.size)
                            .position(x: cx + gift.dx, y: gift.y + Self.float(i, t: t))
                    }
                    Canvas { canvas, _ in
                        for i in Self.gifts.indices {
                            Self.drawStars(i, at: CGPoint(x: cx + Self.gifts[i].dx, y: Self.gifts[i].y), t: t, in: &canvas)
                        }
                    }
                }
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    /// 2.6 pt up and down; every gift has its own pace.
    private static func float(_ i: Int, t: Double) -> CGFloat {
        let period: Double = 4.4 + Double(i) * 0.46
        return CGFloat(2.6 * sin(2 * Double.pi * t / period + Double(i) * 1.7))
    }

    private static func drawGlow(at p: CGPoint, in canvas: inout GraphicsContext) {
        let r: CGFloat = 31
        let glow = Gradient(stops: [
            .init(color: Color(hex: 0xBEECFF).opacity(0.62), location: 0),
            .init(color: Color(hex: 0xAFE4FF).opacity(0.3), location: 0.48),
            .init(color: Color(hex: 0xAAE1FF).opacity(0), location: 1),
        ])
        canvas.fill(Path(ellipseIn: CGRect(x: p.x - r, y: p.y - r, width: r * 2, height: r * 2)),
                    with: .radialGradient(glow, center: p, startRadius: 0, endRadius: r))
    }

    /// Each star fades in, fades out and comes back in a new place. The place follows from the star's number
    /// and the count of its cycles, so nothing has to be stored.
    private static func drawStars(_ gift: Int, at p: CGPoint, t: Double, in canvas: inout GraphicsContext) {
        for star in 0..<starsPerGift {
            let id = gift * starsPerGift + star
            let period: Double = 1.6 + 1.4 * noise(id, 0)
            let clock: Double = t / period + noise(id, 1)
            let cycle = Int(clock.rounded(.down))
            let phase: Double = clock - Double(cycle)
            let glow: Double = (1 - cos(phase * 2 * Double.pi)) / 2          // 0 -> 1 -> 0
            let angle: Double = noise(id, cycle &* 4 &+ 2) * 2 * Double.pi
            let distance: Double = 15 + 12 * noise(id, cycle &* 4 &+ 3)
            let size: Double = (4.5 + 3.5 * noise(id, cycle &* 4 &+ 4)) * (0.3 + 0.7 * glow)
            let centre = CGPoint(x: p.x + CGFloat(cos(angle) * distance), y: p.y + CGFloat(sin(angle) * distance))
            canvas.fill(starPath(centre: centre, size: CGFloat(size)), with: .color(.white.opacity(0.95 * glow)))
        }
    }

    /// Thin four-point star.
    private static func starPath(centre: CGPoint, size: CGFloat) -> Path {
        let long = size / 2, short = size * 0.045
        var path = Path()
        for k in 0..<8 {
            let angle = CGFloat(k) * .pi / 4
            let r = k % 2 == 0 ? long : short * 1.414
            let point = CGPoint(x: centre.x + r * cos(angle), y: centre.y + r * sin(angle))
            if k == 0 { path.move(to: point) } else { path.addLine(to: point) }
        }
        path.closeSubpath()
        return path
    }

    /// Repeatable pseudo-random number in 0..<1.
    private static func noise(_ a: Int, _ b: Int) -> Double {
        var x = UInt64(bitPattern: Int64(a &* 73_856_093 ^ b &* 19_349_663)) &+ 0x9E37_79B9_7F4A_7C15
        x = (x ^ (x >> 30)) &* 0xBF58_476D_1CE4_E5B9
        x = (x ^ (x >> 27)) &* 0x94D0_49BB_1331_11EB
        return Double((x ^ (x >> 31)) % 10_000) / 10_000
    }
}
