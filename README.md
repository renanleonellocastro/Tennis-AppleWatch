<div align="center">

<img src="App/Resources/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="Tennis logo" width="96"/>

# 🎾 Tennis for Apple Watch

**Score, point endings and match stats for your tennis, on Apple Watch.**

Keep the score on your wrist with one tap per point, note how every point
ended, record a Tennis workout in Apple Health with heart rate and GPS, then
send a full visual report of the match to your opponent with one link.

[![CI](https://github.com/renanleonellocastro/Tennis-AppleWatch/actions/workflows/ci.yml/badge.svg)](../../actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-ffaa00.svg)](LICENSE)
[![watchOS](https://img.shields.io/badge/watchOS-%E2%89%A59-ff8800)](https://developer.apple.com/watchos/)
[![Swift](https://img.shields.io/badge/Swift-6-ff5500)](https://swift.org)
[![Coverage](https://img.shields.io/badge/coverage-100%25-aaff00)](docs/QUALITY.md)
[![Languages](https://img.shields.io/badge/languages-6-ff5500)](#-languages)
[![Web report](https://img.shields.io/badge/web%20report-open-aaff00)](https://renanleonellocastro.github.io/Tennis/)
[![Garmin version](https://img.shields.io/badge/also%20on-Garmin-007cc3)](https://github.com/renanleonellocastro/Tennis)

<img src="docs/images/store-hero.png" alt="Tennis: score and match stats on Apple Watch" width="820"/>

[Screenshots](#-screenshots) •
[Features](#-features) •
[Your stats](#-get-your-stats) •
[Build](#-build-from-source) •
[Data and privacy](#-data-and-privacy)

</div>

---

## 📷 Screenshots

<div align="center">

| Live score | Break point | How it ended | Where it went |
|:---:|:---:|:---:|:---:|
| <img src="docs/images/en-49mm-match.png" width="170"/> | <img src="docs/images/en-49mm-breakPoint.png" width="170"/> | <img src="docs/images/en-49mm-ending.png" width="170"/> | <img src="docs/images/en-49mm-outSide.png" width="170"/> |

| You won | Statistics | Practice | Setup |
|:---:|:---:|:---:|:---:|
| <img src="docs/images/en-49mm-final.png" width="170"/> | <img src="docs/images/en-49mm-report.png" width="170"/> | <img src="docs/images/en-49mm-practice.png" width="170"/> | <img src="docs/images/en-49mm-setup.png" width="170"/> |

<sub>Apple Watch Ultra 4 (49mm) simulator with a made up match. The same screens in Portuguese and on the Series 12 (42mm) are in <a href="docs/images">docs/images</a>.</sub>

</div>

## ✨ Features

* 🎾 **Live scoring**: tap the left half for your point, the right half for
  the opponent's. Game points in large digits, the sets above, a ball next
  to the server and a mini court that lights the side to serve from.
* ⚡ **Endings in one tap**: in detailed mode four big tiles ask how the
  point ended: **Out**, **Net**, **Winner** and, when the winner served,
  **Ace**. Each tile says who hit the last ball.
* 📍 **Where the ball went**: after **Out**, one more tap says long, wide
  left, wide right or own side, seen by the player who hit it.
* 🎯 **Serve faults**: **FAULT** marks a second serve (the ball shows a 2);
  a second fault is a double fault and the point goes to the receiver. On
  watches with the double tap gesture, a double tap of your fingers is a
  fault, so you never touch the screen between serves.
* 🏆 **Five formats**: best of 3 sets, 2 sets plus a 10 point match tie
  break, 1 set, pro set to 8 games, or a tie break to 7 only. No advantage
  is a switch.
* 🔔 **Big moments**: **BREAK POINT**, **SET POINT** and **MATCH POINT** in
  the color of the player who holds them, a notice at each change of ends,
  and a different haptic for a point, a fault, an undo, a game and a set.
* ↩️ **Undo and fix**: one swipe to the controls to undo the last entry,
  pause, undo a game or give one to either player. A match cut short by the
  app closing can be resumed from the home screen.
* 📊 **Stats on the watch**: score, serve, point endings, pressure, time and
  body pages for both players; the Digital Crown turns the pages.
* 🏋️ **Practice mode**: count hits and misses in blocks, with the success
  rate of each block.
* ❤️ **A real Tennis workout**: heart rate, calories, steps, distance,
  optional GPS route and a lap at each set, saved in Apple Health and the
  Fitness app.
* 🔗 **Share in one tap**: the final screen offers the link of the web
  report, ready to send from the watch by Messages or Mail. With GPS on,
  the report also draws the map of where you stood on the court.
* 🌍 **6 languages** following the watch: English, Português, Español,
  Français, Deutsch, Italiano.

## 📈 Get your stats

1. End the match and press **Save**. Pick the surface and the type of
   match, and save again.
2. Press **Share report** and send the link to yourself or your opponent.
3. Open the link in any browser. The
   [web report](https://renanleonellocastro.github.io/Tennis/) of the Garmin
   version draws more than 20 cards: points won, the second serve, big
   points, runs, errors by set, heart rate on key points and more.

The whole report travels inside the link, after the `#`, which browsers
never send to a server. The link format is the one of the Garmin version,
proven by a test that decodes the Swift output with the viewer's own code.

## 🎮 Controls

| What you want | How |
|---|---|
| Point for me | Tap the left half |
| Point for the opponent | Tap the right half |
| Serve fault | Tap **FAULT**, or double tap your fingers |
| Undo, pause, fix the score, end | Swipe right to the controls |
| Statistics pages | Turn the Digital Crown |

The full guide is in [docs/USER_GUIDE.md](docs/USER_GUIDE.md).

## ⌚ Requirements

| | Minimum |
|---|---|
| watchOS | 9.0, the lowest version Xcode 27 builds for |
| Apple Watch | Series 4 or newer, SE (every generation) and every Ultra |
| iPhone | None for the app: it is a standalone watch app. The watch itself is set up with an iPhone, which for watchOS 9 means an iPhone 8 or newer on iOS 16 |

A few extras need a newer watch and are skipped quietly on older ones:

* the double tap gesture for **FAULT**: watchOS 11 on Series 9, Ultra 2 or
  newer;
* statistics pages turned up and down with the Digital Crown: watchOS 10;
  on watchOS 9 they turn side to side;
* GPS: any watch with GPS (every supported model has it).

Version 1 is for singles.

## 🌍 Languages

| | Language | |
|---|---|---|
| 🇺🇸 | English | default |
| 🇧🇷 | Português | |
| 🇪🇸 | Español | |
| 🇫🇷 | Français | |
| 🇩🇪 | Deutsch | |
| 🇮🇹 | Italiano | |

## 🔒 Data and privacy

* **No accounts, no ads, no tracking.** The app sends nothing anywhere.
* **Your data stays yours.** The match in progress lives on the watch; saved
  matches are workouts in your own Apple Health.
* **Health data only with your permission.** The app asks to read heart
  rate, calories, steps and distance and to save workouts and routes. It
  asks for your location only when you turn GPS on.
* **Share links carry no location.** A link holds the points, the score,
  the times and the heart rate series. With GPS on it also holds where you
  stood, in meters relative to the court, never GPS coordinates.

## 🛠 Build from source

You need Xcode 16 or newer, [XcodeGen](https://github.com/yonaskolb/XcodeGen)
and Node 20 or newer. The details are in [CONTRIBUTING.md](CONTRIBUTING.md).

```bash
make check        # unit tests at 100% coverage, code rules and the web report test
make project      # generate Tennis.xcodeproj from project.yml
make test         # build the watch app and run the user interface tests
make screenshots  # the screenshots in docs/images
make graphics     # the app icon and the store hero image
```

To run it on your own watch, put `DEVELOPMENT_TEAM = <your team>` in
`Config/Local.xcconfig` (git ignores it), open `Tennis.xcodeproj` and run the
**Tennis** scheme on the watch.

Project layout:

* `Sources/TennisCore`: the rules of tennis, statistics and practice, in
  plain Swift with no Apple framework
* `Sources/TennisShare`: the share link of the web report
* `Sources/TennisKit`: match and practice sessions, screen texts, report
  pages and the ports to Apple Health, storage and haptics
* `Sources/SourceRules`: the code rules `make check` enforces
* `App/`: the SwiftUI watch app, the Apple Health adapter and the string
  catalogs of the six languages
* `Tests/`, `UITests/`: unit, link (`Tests/Viewer`) and user interface
  tests
* `docs/`: [user guide](docs/USER_GUIDE.md),
  [quality bar](docs/QUALITY.md), [testing](docs/TESTING.md),
  [store listing](docs/STORE_LISTING.md) and
  [release checklist](docs/RELEASE_CHECKLIST.md)

## 🤝 Contributing

Ideas and feedback are welcome: open an
[issue](https://github.com/renanleonellocastro/Tennis-AppleWatch/issues).
To change the code, read [CONTRIBUTING.md](CONTRIBUTING.md) first. Every
change passes `make check` and `make test`; the bar is in
[docs/QUALITY.md](docs/QUALITY.md).

## 👨‍👩‍👧 Same family as Tennis for Garmin

This is the Apple Watch port of
[Tennis for Garmin](https://github.com/renanleonellocastro/Tennis), with the
same scoring rules, statistics, look and web report.

## 📄 License

[MIT](LICENSE). Free to use, modify and distribute. If it helps your game,
a ⭐ on the repo is a nice way to say thanks.

<sub>Apple, Apple Watch, Apple Health, watchOS and Digital Crown are trademarks of Apple Inc. This project is not affiliated with Apple.</sub>
