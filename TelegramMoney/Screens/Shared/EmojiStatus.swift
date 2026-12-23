import SwiftUI
import Lottie

/// Animated emoji status after the name (the bee sticker). Stays on the first frame with Reduce Motion.
struct EmojiStatus: View {
    var size: CGFloat = 27
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        LottieView(animation: .named("BeeStatus"))
            .playbackMode(reduceMotion ? .paused(at: .frame(0)) : .playing(.fromProgress(0, toProgress: 1, loopMode: .loop)))
            .frame(width: size, height: size)
            .accessibilityHidden(true)
    }
}

/// A gift sticker held on its first frame: gifts do not move by themselves.
struct StillSticker: View {
    let name: String
    let size: CGFloat

    var body: some View {
        LottieView(animation: .named(name))
            .playbackMode(.paused(at: .frame(0)))
            .frame(width: size, height: size)
    }
}
