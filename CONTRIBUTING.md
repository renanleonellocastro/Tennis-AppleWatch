# Contributing

Thank you for helping. This file has the one time setup and the steps every
change follows.

## Setup

1. Install Xcode 16 or newer and open it once, so it installs its
   components and a watchOS simulator.
2. Install XcodeGen and Node: `brew install xcodegen node`.
3. Clone the repository and run `make check`. The first run clones the web
   report of the Garmin version at a pinned commit into `.build/`.

The Xcode project is generated from `project.yml` and is not committed. Run
`make project` after you add or move a file.

## Signing for a real watch

Simulator builds need no signing. To run the app on your own watch, create
`Config/Local.xcconfig` with your team:

```
DEVELOPMENT_TEAM = ABCDE12345
```

The file is ignored by git. Never commit a team id, a certificate or a
provisioning profile.

## Every change

1. Create a branch from `main`.
2. Write the test first, then the code.
3. Run `make check` and `make test`. Both must pass.
4. Open a pull request. CI runs the same targets on macOS.

The rules the code follows are in [docs/QUALITY.md](docs/QUALITY.md) and the
test strategy is in [docs/TESTING.md](docs/TESTING.md).

## Texts

Every text on screen has a key in `TextKey` and a line in each of the six
`App/Resources/*.lproj/Localizable.strings` catalogs. `make check` fails when
a catalog misses a key, has an unknown one or has an empty text.
