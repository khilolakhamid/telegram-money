//
//  ProfilePosts.swift
//  TelegramMoney
//
//  Posts / Gifts / Archived Posts tabs, the album row and the posts grid.
//

import SwiftUI
import Lottie

struct ProfileTabs: View {
    enum Tab: String, CaseIterable, Identifiable {
        case posts = "Posts", gifts = "Gifts", archived = "Archived Posts"
        var id: Self { self }
    }

    @Binding var selection: Tab
    @Namespace private var pill
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private static let gifts = ["CanePink", "CaneRainbow", "CaneGreen"]
    private static let glass = Color(hex: 0xF7F6FB)

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Tab.allCases) { tab in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) { selection = tab }
                } label: {
                    label(tab)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(selection == tab ? .isSelected : [])
            }
        }
        .padding(3)
        .frame(height: 40)
        .background {
            Capsule().fill(LinearGradient(stops: [
                .init(color: .white, location: 0), .init(color: Self.glass, location: 0.3),
                .init(color: Self.glass, location: 0.7), .init(color: .white, location: 1),
            ], startPoint: .top, endPoint: .bottom))
        }
        .overlay(Capsule().strokeBorder(.black.opacity(0.18), lineWidth: TG.hairline))
        .shadow(color: .black.opacity(0.04), radius: 5, y: 3)
    }

    private func label(_ tab: Tab) -> some View {
        HStack(spacing: 0) {
            Text(tab.rawValue)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(.black)
                .lineLimit(1)
                .fixedSize()
            if tab == .gifts {
                HStack(spacing: 0) {                       // three animated gifts right after the label
                    ForEach(Self.gifts, id: \.self) { name in
                        LottieView(animation: .named(name))
                            .playbackMode(reduceMotion ? .paused(at: .frame(0))
                                                       : .playing(.fromProgress(0, toProgress: 1, loopMode: .loop)))
                            .frame(width: 20, height: 20)
                    }
                }
                .padding(.leading, 4)
                .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, 16.8)
        .frame(height: 34)
        .background {
            if selection == tab {
                Capsule().fill(Color(hex: 0xE5E4E9)).matchedGeometryEffect(id: "pill", in: pill)
            }
        }
        .contentShape(Capsule())
    }
}

/// All Stories / + Add Album.
struct AlbumRow: View {
    var body: some View {
        HStack(spacing: 9) {
            chip("All Stories").background(Color(hex: 0xE3E3E8), in: Capsule())
            chip("+ Add Album")
        }
    }

    private func chip(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 15, weight: .medium))
            .foregroundStyle(.black)
            .padding(.horizontal, 12.3)
            .frame(height: 33.7)
    }
}

/// Edge-to-edge grid: three columns, 160-pt tiles, 1-pt gaps, the view counter in the corner.
struct PostsGrid: View {
    let posts: [Post]
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 1), count: 3)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 1) {
            ForEach(posts) { post in
                Color(hex: 0xC7C7CC)
                    .frame(height: 160)
                    .overlay { Image(post.photo).resizable().scaledToFill() }
                    .clipped()
                    .overlay(alignment: .bottomLeading) {
                        HStack(spacing: 4.6) {
                            Image("Eye").resizable().frame(width: 12.4, height: 7.9)
                            Text(post.views).font(.system(size: 11, weight: .semibold))
                        }
                        .foregroundStyle(.white)
                        .shadow(color: .black.opacity(0.45), radius: 2)
                        .padding(.leading, 7.3)
                        .padding(.bottom, 6)
                    }
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Post, \(post.views) views")
            }
        }
    }
}
