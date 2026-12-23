import SwiftUI

/// One flake of the header pattern: dx from the centre of the screen, y from its top, size, opacity.
struct Snowflake {
    let dx: CGFloat, y: CGFloat, size: CGFloat, alpha: Double
    init(_ dx: CGFloat, _ y: CGFloat, _ size: CGFloat, _ alpha: Double) {
        self.dx = dx; self.y = y; self.size = size; self.alpha = alpha
    }
}

struct SnowflakePattern: View {
    let flakes: [Snowflake]

    var body: some View {
        GeometryReader { geo in
            ForEach(flakes.indices, id: \.self) { i in
                Image("Snowflake")
                    .resizable()
                    .frame(width: flakes[i].size, height: flakes[i].size)
                    .foregroundStyle(Color(hex: 0x0F3180).opacity(flakes[i].alpha))
                    .position(x: geo.size.width / 2 + flakes[i].dx, y: flakes[i].y)
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}
