//
//  RowGroup.swift
//  TelegramMoney
//
//  White cards of 52-pt rows used by Settings and the privacy pages, plus section headers and footers.
//

import SwiftUI

/// One row: plain data, no UI.
struct RowItem: Identifiable {
    enum Leading {
        case none
        case icon(RowIcon)
        case gram                               // the blue Gram mark of the Money row
    }

    var title: String
    var leading: Leading = .none
    var value = ""
    var valueFraction = ""                      // smaller decimals after the value: 248 ,50
    var isNew = false                           // blue NEW badge
    var isPremium = false                       // Telegram Premium star after the title
    var isAction = false                        // blue title, no chevron
    var route: Route?
    var id: String { title }
}

struct RowGroup: View {
    /// Text and separator insets differ a little between the pages.
    enum Style {
        case settings, privacyIcons, plain
        var iconInset: CGFloat { self == .privacyIcons ? 14 : 16 }
        var textInset: CGFloat {
            switch self {
            case .settings: return 61.3
            case .privacyIcons: return 59.7
            case .plain: return 16.3
            }
        }
        var separatorInset: CGFloat {
            switch self {
            case .settings: return 60
            case .privacyIcons: return 59
            case .plain: return 16
            }
        }
    }

    let items: [RowItem]
    var style: Style = .settings
    var onOpen: (Route) -> Void = { _ in }

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                Button {
                    if let route = item.route { onOpen(route) }
                } label: {
                    RowLabel(item: item, style: style)
                }
                .buttonStyle(RowButtonStyle())
                .overlay(alignment: .top) {
                    if index > 0 { RowSeparator(leading: style.separatorInset) }
                }
            }
        }
        .cardBackground()
    }
}

private struct RowLabel: View {
    let item: RowItem
    let style: RowGroup.Style

    var body: some View {
        HStack(spacing: 0) {
            Text(item.title)
                .font(.system(size: 17))
                .foregroundStyle(item.isAction ? TG.blue : .black)
                .lineLimit(1)
            if item.isPremium { PremiumStar().padding(.leading, 6) }
            if item.isNew { NewBadge().padding(.leading, 7) }
            Spacer(minLength: 8)
            if !item.value.isEmpty {
                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text(item.value).font(.system(size: 17))
                    Text(item.valueFraction).font(.system(size: 13.5))
                }
                .foregroundStyle(TG.secondary)
                .padding(.trailing, 12.6)
            }
            if !item.isAction { Chevron() }
        }
        .padding(.leading, style.textInset)
        .padding(.trailing, 15)
        .frame(height: TG.rowHeight)
        .overlay(alignment: .leading) { leading.padding(.leading, style.iconInset) }
        .contentShape(Rectangle())
    }

    @ViewBuilder private var leading: some View {
        switch item.leading {
        case .none: EmptyView()
        case .icon(let icon): RowIconView(icon: icon)
        case .gram: GramMark().frame(width: 28.2, height: 24)
        }
    }
}

struct RowButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? Color(hex: 0xE8E8EC) : .white)
    }
}

struct RowSeparator: View {
    let leading: CGFloat

    var body: some View {
        Rectangle()
            .fill(TG.separator)
            .frame(height: TG.hairline)
            .padding(.leading, leading)
            .padding(.trailing, 16)
            .allowsHitTesting(false)
    }
}

struct Chevron: View {
    var body: some View {
        Path { p in
            p.move(to: CGPoint(x: 1.3, y: 1.3))
            p.addLine(to: CGPoint(x: 6.6, y: 6.5))
            p.addLine(to: CGPoint(x: 1.3, y: 11.7))
        }
        .stroke(TG.chevron, style: StrokeStyle(lineWidth: 2.1, lineCap: .round, lineJoin: .round))
        .frame(width: 8, height: 13)
        .accessibilityHidden(true)
    }
}

private struct NewBadge: View {
    var body: some View {
        Text("NEW")
            .font(.system(size: 11, weight: .medium))
            .foregroundStyle(.white)
            .padding(.horizontal, 4.4)
            .frame(height: 16.4)
            .background(TG.blue, in: RoundedRectangle(cornerRadius: 5, style: .continuous))
    }
}

private struct PremiumStar: View {
    var body: some View {
        Image("PremiumStar")
            .resizable()
            .frame(width: 16, height: 15.3)
            .foregroundStyle(LinearGradient(colors: [Color(hex: 0x6B93FF), Color(hex: 0x8878FF), Color(hex: 0xAF71E8)],
                                            startPoint: UnitPoint(x: 0.1, y: 0.95), endPoint: UnitPoint(x: 0.75, y: 0)))
            .offset(y: -1.3)
            .accessibilityLabel("Telegram Premium")
    }
}

struct SectionHeader: View {
    let text: String
    init(_ text: String) { self.text = text }

    var body: some View {
        Text(text.uppercased())
            .font(.system(size: 13))
            .foregroundStyle(TG.footnote)
            .frame(maxWidth: .infinity, minHeight: 16, alignment: .leading)
            .padding(.horizontal, 15.3)
            .padding(.top, 42)
            .padding(.bottom, 6)
    }
}

struct SectionFooter: View {
    let text: Text
    init(_ text: String) { self.text = Text(text) }
    init(_ text: Text) { self.text = text }

    var body: some View {
        text
            .font(.system(size: 13))
            .foregroundStyle(TG.footnote)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 15.3)
            .padding(.top, 7)
    }
}

extension View {
    func cardBackground() -> some View {
        background(.white)
            .clipShape(RoundedRectangle(cornerRadius: TG.cardRadius, style: .continuous))
    }
}
