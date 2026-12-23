//
//  PrivacyControls.swift
//  TelegramMoney
//
//  Controls of the Money page: the wide iOS 26 switch and the checkmark list.
//

import SwiftUI

struct ToggleRow: View {
    let title: String
    @Binding var isOn: Bool

    var body: some View {
        Toggle(title, isOn: $isOn)
            .toggleStyle(WideSwitchStyle())
            .font(.system(size: 17))
            .foregroundStyle(.black)
            .padding(.leading, 16.3)
            .padding(.trailing, 15)
            .frame(height: TG.rowHeight)
            .cardBackground()
    }
}

/// 63 x 28 pt track with a 37 x 24 pt knob.
private struct WideSwitchStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) { configuration.isOn.toggle() }
        } label: {
            HStack(spacing: 8) {
                configuration.label
                Spacer(minLength: 0)
                Capsule()
                    .fill(configuration.isOn ? TG.green : Color(hex: 0xC6C6C8))
                    .frame(width: 63, height: 28)
                    .overlay(alignment: configuration.isOn ? .trailing : .leading) {
                        Capsule().fill(.white).frame(width: 37, height: 24).padding(2)
                    }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(.isToggle)
        .accessibilityValue(configuration.isOn ? "On" : "Off")
    }
}

struct AudienceList: View {
    @Binding var selection: Audience

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(Audience.allCases.enumerated()), id: \.element) { index, option in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) { selection = option }
                } label: {
                    Text(option.rawValue)
                        .font(.system(size: 17))
                        .foregroundStyle(.black)
                        .padding(.leading, 62.3)
                        .frame(maxWidth: .infinity, minHeight: TG.rowHeight, alignment: .leading)
                        .overlay(alignment: .leading) {
                            Image(systemName: "checkmark")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(TG.blue)
                                .opacity(selection == option ? 1 : 0)
                                .padding(.leading, 23.5)
                        }
                        .contentShape(Rectangle())
                }
                .buttonStyle(RowButtonStyle())
                .accessibilityAddTraits(selection == option ? .isSelected : [])
                .overlay(alignment: .top) {
                    if index > 0 { RowSeparator(leading: 62) }
                }
            }
        }
        .cardBackground()
    }
}
