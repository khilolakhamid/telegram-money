# telegram-money

An iOS prototype of a **Money balance on the Telegram profile**: the profile shows how many Grams a person has,
and a new **Money** page in *Privacy and Security* decides whether the balance is visible and who can send money.

> **This is a demonstration interface, not the official Telegram app.** It is not affiliated with or endorsed by
> Telegram. It imitates the look of Telegram for iOS (the new profile with glass gift bubbles, iOS 26 lists and tab
> bar) so the feature can be judged in a realistic setting. Some materials (stickers, icons) come from the real
> Telegram app or from the owner — see [Assets](#assets).

The screens are built at 1 : 1 scale from @3x reference screenshots: 393 × 852 pt.

## Features

- **Balance on the profile.** A glass **Balance** button under the status shows the Gram mark and the amount.
- **Money privacy page.** *Settings → Privacy and Security → Money*:
  - **Show Balance in Profile** hides the button from the profile; the phone number, tabs and posts move up into
    its place.
  - **Who can send me money**: Everybody, My Contacts or Nobody. The choice is also shown in the Money row of the
    privacy list.
  - **Exceptions** follow the choice: *Never Allow* for Everybody, *Always Allow* for Nobody, both for My Contacts.
- **Profile.** Blue gradient hero with a snowflake pattern, the avatar, the name with an animated emoji status, the
  level badge, the Posts / Gifts / Archived Posts tabs, the album row and the posts grid.
- **Glass gift bubbles.** Six soft, wobbly glass bubbles orbit the avatar clockwise: big in front, small behind it.
  The glass bends the scene behind it with a Metal distortion shader (`BubbleLens.metal`). The gifts inside stay
  still.
- **Settings.** The same gifts float around the avatar with a soft light and twinkling stars. While the page scrolls,
  the avatar slides into the Dynamic Island, the name settles between the buttons and the bar turns light.
- **Reduce Motion.** Every looping animation stops on a still frame when *Reduce Motion* is on.

The money settings are kept in `UserDefaults`, so they survive a restart. All other values are placeholders.

## Requirements

- Xcode 16 or newer, iOS 17 or newer.
- [XcodeGen](https://github.com/yonaskolb/XcodeGen) to create the Xcode project from `project.yml`.
- One dependency, [lottie-spm](https://github.com/airbnb/lottie-spm) (animated stickers), resolved
  automatically by Swift Package Manager.

## Run it

```bash
brew install xcodegen
xcodegen                       # creates TelegramMoney.xcodeproj
open TelegramMoney.xcodeproj
```

Choose the **TelegramMoney** scheme and run it on an iPhone simulator, or set your Team under
*Signing & Capabilities* to run it on a device.

**Try the feature:** the app opens on the profile. Tap **Back** → **Privacy and Security** → **Money**, turn
**Show Balance in Profile** off, go back to Settings and open **My Profile**.

Every screen also has a SwiftUI preview (`#Preview`).

## Project layout

```text
telegram-money/
├── project.yml                         XcodeGen spec (iOS 17, Lottie)
├── TelegramMoney/
│   ├── App/
│   │   ├── TelegramMoneyApp.swift        app entry
│   │   └── RootView.swift                navigation between the four screens
│   ├── Theme/Theme.swift                 colours, sizes, Color(hex:), baseline helper
│   ├── Models/
│   │   ├── Profile.swift                   what the profile shows
│   │   ├── MoneyPrivacy.swift              the money settings, shared by all screens
│   │   └── Grams.swift                     number formatting
│   ├── Screens/
│   │   ├── Profile/                        the profile, hero, bubbles, balance button, tabs and posts
│   │   ├── Settings/                       Settings, its header, floating gifts, tab bar
│   │   ├── Privacy/                        Privacy and Security, Money
│   │   └── Shared/                         glass buttons, rows, icons, switch, checkmark list
│   ├── Shaders/BubbleLens.metal          glass refraction of the bubbles
│   └── Resources/
│       ├── Assets.xcassets                 icons (SVG) and photos
│       └── Lottie/                         animated stickers (Lottie JSON)
├── design/
│   ├── source/                           original design files: icons, stickers (.tgs), photos
│   └── redrawn/                          two icons redrawn from the reference screenshots
└── .github/workflows/ci.yml            builds the app on every push
```

Models hold plain data with no UI. `MoneyPrivacy` is one object shared by the profile, the privacy list and the Money
page, so a change on one screen shows on the others. Screens get their data as values and report taps through
closures (`onBack`, `onOpen`); only `RootView` knows how they are connected. Lists are described as data (`RowItem`)
and drawn by one component (`RowGroup`).

## Assets

- `design/source/stickers/`: animated stickers taken from Telegram — the bee emoji status, six candy-cane gifts and
  the Gram icon. They are TGS files (gzip-compressed Lottie JSON); the app uses them unpacked in
  `TelegramMoney/Resources/Lottie/`. The Gram icon is not animated and is used as two vector layers.
- `design/source/icons/`: interface icons from the owner's Telegram-style mock-ups. In the app they are cropped to
  their outline; the Contacts icon is mirrored to match Telegram.
- `design/redrawn/`: the Devices and Auto-Delete icons, redrawn to match the current Telegram app.
- `design/source/photos/`: the avatar and the post photo, provided by the owner.

These files belong to Telegram and their authors and are used here only to demonstrate the feature.

## Status

A design prototype. Sending money, the exceptions list and the other Settings pages are not connected yet: those rows
have no action. The balance is a sample value in `Profile.swift`.

## License

The source code is released under the [MIT License](LICENSE).
