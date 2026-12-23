//
//  RootView.swift
//  TelegramMoney
//
//  Navigation: Settings is the root. The app opens on the profile, so Back shows Settings.
//

import SwiftUI

enum Route: Hashable {
    case profile
    case privacySecurity
    case money
}

struct RootView: View {
    @State private var path: [Route] = [.profile]
    @State private var isSettingsCollapsed = false       // the blue header has scrolled away
    @StateObject private var privacy = MoneyPrivacy()
    private let profile = Profile()

    /// White status bar on the blue headers, black on the grey pages.
    private var hasLightStatusBar: Bool {
        switch path.last {
        case .profile: return true
        case .privacySecurity, .money: return false
        case nil: return !isSettingsCollapsed
        }
    }

    var body: some View {
        NavigationStack(path: $path) {
            SettingsView(profile: profile, isCollapsed: $isSettingsCollapsed) { path.append($0) }
                .toolbar(.hidden, for: .navigationBar)
                .navigationDestination(for: Route.self) { route in
                    destination(route)
                        .toolbar(.hidden, for: .navigationBar)
                }
        }
        .preferredColorScheme(hasLightStatusBar ? .dark : .light)
    }

    @ViewBuilder private func destination(_ route: Route) -> some View {
        switch route {
        case .profile:
            ProfileView(profile: profile, privacy: privacy, onBack: goBack)
        case .privacySecurity:
            PrivacySecurityView(privacy: privacy, onBack: goBack) { path.append($0) }
        case .money:
            MoneyPrivacyView(privacy: privacy, onBack: goBack)
        }
    }

    private func goBack() {
        if !path.isEmpty { path.removeLast() }
    }
}

#Preview { RootView() }
