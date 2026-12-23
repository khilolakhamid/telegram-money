//
//  HeroBubbles.swift
//  TelegramMoney
//
//  Six soft glass bubbles with gifts orbit the avatar clockwise, like a carousel seen from the front: big while
//  they pass in front, small at the back, where they slip behind the avatar. The glass bends what is behind it
//  (Metal `bubbleLens`). The gift inside stays still; only the bubble wobbles, and small stars twinkle around it.
//  Drawn twice: `.back` under the avatar, `.front` above it; each layer shows only its own bubbles.
//

import SwiftUI

struct HeroBubbles: View {
    enum Layer { case back, front }
    let layer: Layer
    let profile: Profile
    var fadeShift: CGFloat = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    static let height: CGFloat = 300
    static let diameter: CGFloat = 66             // box at the very front; the wobbly outline stays inside
    private static let orbit = (centreY: CGFloat(141), a: CGFloat(138), b: CGFloat(52), period: 18.0)

    private struct Bubble { let sticker: String; let size: CGFloat; let da: CGFloat; let db: CGFloat; let phase: Double }
    /// Uneven spacing and sizes: the bubbles drift in a loose crowd, not as a symmetric ring.
    private static let bubbles = [
        Bubble(sticker: "CaneRainbow", size: 1.0, da: 0, db: 0, phase: 0),
        Bubble(sticker: "CanePink", size: 0.88, da: 10, db: -6, phase: 0.13),
        Bubble(sticker: "CaneBlue", size: 0.96, da: -8, db: 5, phase: 0.31),
        Bubble(sticker: "CaneGreen", size: 0.84, da: 16, db: 3, phase: 0.47),
        Bubble(sticker: "CaneStar", size: 0.92, da: -12, db: -5, phase: 0.63),
        Bubble(sticker: "CaneSilver", size: 0.86, da: 6, db: 8, phase: 0.81),
    ]

    struct Placement { let index: Int; let x: CGFloat; let y: CGFloat; let z: Double; let d: CGFloat; let squash: CGFloat }

    /// Typed step by step: one long mixed CGFloat / Double expression is too slow for the type checker.
    private static func placement(_ i: Int, t: Double, cx: CGFloat) -> Placement {
        let b = bubbles[i]
        let n = Double(i)
        let th: Double = 2 * Double.pi * (t / orbit.period + b.phase) + Double.pi / 2
        let z: Double = sin(th)                                       // 1 in front (bottom), -1 at the back (top)
        let x: CGFloat = cx + (orbit.a + b.da) * CGFloat(cos(th))
        let bob: Double = 3 * sin(2 * Double.pi * t / 4.3 + n * 2)    // slow vertical drift
        let y: CGFloat = orbit.centreY + (orbit.b + b.db) * CGFloat(z) + CGFloat(bob)
        let depth: Double = 0.62 + 0.38 * (z + 1) / 2                 // big in front, still well visible at the back
        let squash: Double = 0.035 * sin(2 * Double.pi * t / 2.9 + n * 1.9)
        return Placement(index: i, x: x, y: y, z: z, d: diameter * b.size * CGFloat(depth), squash: CGFloat(squash))
    }

    var body: some View {
        GeometryReader { geo in
            let cx = geo.size.width / 2
            TimelineView(.animation(paused: reduceMotion)) { context in
                let t = reduceMotion ? 2 : context.date.timeIntervalSinceReferenceDate
                let all = Self.bubbles.indices.map { Self.placement($0, t: t, cx: cx) }
                let shown = all.filter { (layer == .front) == ($0.z > -0.2) }.sorted { $0.z < $1.z }
                ZStack(alignment: .topLeading) {
                    ForEach(shown, id: \.index) { p in
                        GiftBubble(placement: p, sticker: Self.bubbles[p.index].sticker, t: t,
                                   screenWidth: geo.size.width, profile: profile, fadeShift: fadeShift)
                            .position(x: p.x, y: p.y)
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height, alignment: .topLeading)
            }
        }
        .frame(height: Self.height)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// Wobbly outline: an egg-shaped soft blob whose bulges slowly turn (the radius ripples with 2 and 3 lobes).
private struct BlobShape: Shape {
    var t: Double
    var n: Int

    func path(in rect: CGRect) -> Path {
        let R = min(rect.width, rect.height) / 2
        let nn = Double(n)
        let a2: Double = 0.075 + 0.025 * sin(t / 2.3 + nn)
        let a3: Double = 0.035 + 0.015 * sin(t / 1.7 + nn * 2)
        let p2: Double = t * 2 * Double.pi / 7 + nn
        let p3: Double = -t * 2 * Double.pi / 5.3 + nn * 2
        let k: CGFloat = R / CGFloat(1 + a2 + a3) - 0.7
        var path = Path()
        for j in 0...40 {
            let a: Double = Double(j) / 40 * 2 * Double.pi
            let ripple: Double = 1 + a2 * cos(2 * (a - p2)) + a3 * cos(3 * (a - p3))
            let r: CGFloat = k * CGFloat(ripple)
            let pt = CGPoint(x: rect.midX + r * CGFloat(cos(a)), y: rect.midY + r * CGFloat(sin(a)))
            if j == 0 { path.move(to: pt) } else { path.addLine(to: pt) }
        }
        path.closeSubpath()
        return path
    }
}

private struct GiftBubble: View {
    let placement: HeroBubbles.Placement
    let sticker: String
    let t: Double
    let screenWidth: CGFloat
    let profile: Profile
    let fadeShift: CGFloat

    var body: some View {
        let d = placement.d, i = placement.index
        let box = d * 1.6                                    // lens box: the rim looks up to 0.45 R outside the bubble
        let shape = BlobShape(t: t, n: i)
        ZStack {
            HeroBackdrop(profile: profile, width: screenWidth, fadeShift: fadeShift)
                .offset(x: box / 2 - placement.x, y: box / 2 - placement.y)
                .frame(width: box, height: box, alignment: .topLeading)
                .clipped()
                .distortionEffect(ShaderLibrary.bubbleLens(.boundingRect, .float(d / 2)),
                                  maxSampleOffset: CGSize(width: d / 4, height: d / 4))
                .frame(width: d, height: d)
            // milky glass, whiter towards the rim, thin light edge
            shape.fill(RadialGradient(stops: [
                .init(color: .white.opacity(0.10), location: 0),
                .init(color: .white.opacity(0.12), location: 0.5),
                .init(color: .white.opacity(0.17), location: 0.75),
                .init(color: .white.opacity(0.30), location: 0.93),
                .init(color: .white.opacity(0.42), location: 1),
            ], center: .center, startRadius: 0, endRadius: d / 2))
            shape.stroke(.white.opacity(0.42), lineWidth: 1.2)
            StillSticker(name: sticker, size: d * 0.44)
                .scaleEffect(x: 1 / (1 + placement.squash), y: 1 / (1 - placement.squash))   // the wobble does not touch the gift
            ForEach(0..<7, id: \.self) { star($0, bubble: i, d: d) }
        }
        .frame(width: d, height: d)
        .clipShape(shape)
        .scaleEffect(x: 1 + placement.squash, y: 1 - placement.squash)
    }

    private func star(_ j: Int, bubble i: Int, d: CGFloat) -> some View {
        let angle: Double = Double(j) * 2 * Double.pi / 7 + Double(i)
        let r: CGFloat = d * (0.27 + 0.08 * CGFloat((j * 3) % 4) / 3)
        let size: CGFloat = d * (0.07 + 0.035 * CGFloat(j % 3))
        let delay: Double = (Double(j) * 0.34 + Double(i) * 0.5).truncatingRemainder(dividingBy: 2.4)
        let phase: Double = (t + 2.4 - delay).truncatingRemainder(dividingBy: 2.4) / 2.4
        let glow: Double = (1 - cos(phase * 2 * Double.pi)) / 2               // 0 -> 1 -> 0
        return Image("Sparkle")
            .resizable()
            .frame(width: size, height: size)
            .foregroundStyle(.white)
            .scaleEffect(0.4 + 0.6 * glow)
            .opacity(0.85 * glow)
            .offset(x: r * CGFloat(cos(angle)), y: r * CGFloat(sin(angle)))
    }
}

/// Plain copy of what sits behind the bubbles, laid out in screen coordinates like the real header.
/// Pure SwiftUI (no Lottie), so the Metal shader can sample it.
private struct HeroBackdrop: View {
    let profile: Profile
    let width: CGFloat
    let fadeShift: CGFloat

    var body: some View {
        ZStack(alignment: .top) {
            ProfileHero(fadeShift: fadeShift)
            ProfileIdentity.avatar()
            ProfileIdentity(profile: profile, isStill: true)
        }
        .frame(width: width, height: ProfileHero.height, alignment: .top)
    }
}
