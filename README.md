# Skipper First Aid Study Guide

**Coming soon to the App Store.** Website: [meltemiapps.co.uk/skipper-first-aid](https://meltemiapps.co.uk/skipper-first-aid/)

An open-source iPhone and iPad app for revising marine first aid: assessing a casualty, CPR, drowning, cold water and hypothermia, bleeding, burns, injuries, medical emergencies and calling for help at sea.

> [!IMPORTANT]
> **Unofficial.** This app is unofficial and is not affiliated with, endorsed by or associated with the RYA or any other organisation.
>
> It is a revision aid only, not a substitute for a certified first aid course or medical advice. **In an emergency, call for help first** (VHF channel 16 / DSC, 112 or 999).

The lesson content has been through independent clinical review. The guidance it is based on is listed in [SOURCES.md](SOURCES.md).

Website: https://meltemiapps.co.uk/skipper-first-aid/ · [Privacy policy](https://meltemiapps.co.uk/skipper-first-aid/privacy/) · [Support](https://meltemiapps.co.uk/skipper-first-aid/support/) (support@meltemiapps.co.uk)

## Content status

Corrections with a source are welcome (see [CONTRIBUTING.md](CONTRIBUTING.md)).

## Features

- 12 modules, 68 lessons, 11 illustrations, 72 practice questions and 16 offline quick-reference cards
- Interface in 16 languages: English, Greek, Spanish, Italian, French, Portuguese (Portugal), German, Dutch, Polish, Russian, Serbian (Cyrillic), Danish, Swedish, Norwegian Bokmål, Finnish and Arabic (right-to-left)
- Temperature in °C or °F and measurements in metric or imperial. Both default to the device region and can be changed in Settings
- Progress stored on the device only. No account, analytics, ads or network access
- SwiftUI, iOS 17+, no third-party dependencies

## Build

Requirements: macOS with **Xcode 26 or later** (iOS 26 SDK for Liquid Glass). The app runs on **iOS 17 or later**; Liquid Glass is used on iOS 26 and a frosted fallback before that.

1. Open `SkipperFirstAid.xcodeproj`.
2. Select the **SkipperFirstAid** target › **Signing & Capabilities**, choose your Team and change the bundle identifier from `com.meltemiapps.skipperfirstaid` to your own.
3. Choose an iPhone simulator or device and press **Run**.

From the command line:

```sh
xcodebuild -project SkipperFirstAid.xcodeproj -scheme SkipperFirstAid \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  -derivedDataPath build/DerivedData build

# Unit and UI tests
xcodebuild -project SkipperFirstAid.xcodeproj -scheme SkipperFirstAid \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  -derivedDataPath build/DerivedData test

# Content and localisation checks (no Xcode needed; also run by CI)
python3 tools/check.py
```

The project uses a synchronised folder, so new files added under `SkipperFirstAid/` are picked up automatically.

## Project layout

```
SkipperFirstAid/
  App/          App entry, theme, configuration (privacy URL, support email)
  Models/       Content model, stores (content, progress, settings), unit formatter
  Views/        SwiftUI screens
  Resources/    content_<lang>.json, asset catalogue, privacy manifest
  <lang>.lproj/ Generated interface strings (do not edit by hand)
tools/
  ui_strings/   Source of all interface text, one file per language
  gen_strings.py  Builds the .lproj files from ui_strings
  check.py      Validates content, unit tokens and localisation keys
  gen_xcodeproj.py  Regenerates the Xcode project file if build settings change
```

## Content and units

Lesson text lives in `SkipperFirstAid/Resources/content_en.json`. Each language can have its own `content_<code>.json`. Until a reviewed file exists for a language, the app shows English content with a notice.

Values that depend on units are written as tokens and converted at display time:

| Token | Metric | Imperial |
|---|---|---|
| `{temp:35}` | 35 °C | 95 °F |
| `{cm:5-6}` | 5–6 cm | 2–2.4 in |
| `{m:2}` | 2 m | 7 ft |

Distance, weight and pressure units are deliberately left out because first aid content doesn't need them.

## Contributing

Contributions are welcome, especially reviewed translations of lesson content. See [CONTRIBUTING.md](CONTRIBUTING.md). Run `python3 tools/check.py` before opening a pull request.

## Licence

- Code: [MIT](LICENSE)
- Lesson content, interface text, privacy policy and icon: [CC BY 4.0](CONTENT_LICENSE.md)

## Privacy

The app collects no data. See [PRIVACY_POLICY.md](PRIVACY_POLICY.md).
