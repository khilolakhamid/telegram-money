import SwiftUI

/// Glass "Balance" capsule under the status: the Gram mark and the amount with small decimals.
struct BalanceButton: View {
    let balance: Double
    var action: () -> Void = {}

    var body: some View {
        let amount = Grams.parts(balance)
        Button(action: action) {
            HStack(spacing: 0) {
                Text("Balance:").font(.system(size: 13))
                GramMark(onGlass: true)
                    .frame(width: 13.5, height: 11.5)
                    .padding(.leading, 6)
                    .padding(.trailing, 5)
                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text(amount.whole).font(.system(size: 13.5, weight: .bold))
                    Text(amount.fraction).font(.system(size: 10.5, weight: .semibold)).kerning(0.3)
                }
                Path { p in
                    p.move(to: CGPoint(x: 0.9, y: 0.9))
                    p.addLine(to: CGPoint(x: 5.5, y: 5.2))
                    p.addLine(to: CGPoint(x: 0.9, y: 9.5))
                }
                .stroke(.white, style: StrokeStyle(lineWidth: 1.3, lineCap: .round, lineJoin: .round))
                .frame(width: 6.6, height: 10.4)
                .padding(.leading, 6.6)
            }
            .foregroundStyle(.white)
            .padding(.leading, 12.6)
            .padding(.trailing, 13)
            .frame(height: 24.4)
            .background { GlassCapsule() }
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Balance: \(amount.whole)\(amount.fraction) Grams")
    }
}
