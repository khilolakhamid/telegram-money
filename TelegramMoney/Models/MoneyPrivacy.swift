import SwiftUI

/// Who is allowed to do something, as in Telegram's privacy pages.
enum Audience: String, CaseIterable, Identifiable {
    case everybody = "Everybody"
    case contacts = "My Contacts"
    case nobody = "Nobody"
    var id: Self { self }

    /// Exceptions that make sense for the choice: nobody can be added to "everybody" and vice versa.
    var allowsAlwaysAllow: Bool { self != .everybody }
    var allowsNeverAllow: Bool { self != .nobody }
}

/// The Money privacy settings. One object is shared by the profile, the privacy list and the Money page,
/// so a change on one screen shows on the others. Kept in UserDefaults.
final class MoneyPrivacy: ObservableObject {
    @AppStorage("money.showsBalanceInProfile") var showsBalanceInProfile = true
    @AppStorage("money.senders") var senders: Audience = .everybody
}
