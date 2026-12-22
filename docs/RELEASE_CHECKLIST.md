# Release checklist for 1.0.0

The steps only the owner can do, in order. Nothing here is automated, and no
secret, certificate or team id is ever committed.

## 1. Apple Developer Program

1. Enroll at https://developer.apple.com/programs/ (US$ 99 a year).
2. Note the team id (Membership details). It goes only in
   `Config/Local.xcconfig`, which git ignores.

## 2. Test on a real watch

1. `make project`, open `Tennis.xcodeproj`, choose the **Tennis** scheme
   and your watch, and run.
2. Allow the Health permissions when the app asks.
3. Play a short match in detailed mode and check:
   * points, faults, every ending and every out side;
   * the double tap gesture marks a fault (Series 9, Ultra 2 or newer);
   * haptics for point, fault, undo, game, set and match;
   * pause and resume; close the app in the middle and resume from home;
   * end, save, then the workout in the Fitness app with heart rate,
     calories, laps per set and, with GPS on, the route on the map;
   * Share report sends a link that opens the right report in a browser.
4. Repeat a practice with two blocks.
5. If you can, repeat a short match on an older watch (Series 4 to 8 or SE
   on watchOS 9 or 10): the statistics pages turn side to side there.

## 3. App Store Connect

1. Create the app: platform watchOS, bundle id
   `io.github.renanleonellocastro.tennis.watchkitapp`, SKU `tennis-watch`.
2. Paste the texts of [STORE_LISTING.md](STORE_LISTING.md) in English and
   Portuguese, the screenshots and the privacy answers.
3. In Xcode, Product, Archive, then Distribute App to App Store Connect.
4. Add the build to the version, answer the export compliance question (no
   encryption beyond the system's) and submit for review.

## 4. After approval

1. Add the App Store badge and link to the README.
2. Move the Unreleased section of the CHANGELOG to 1.0.0 with the date.
3. Tag `v1.0.0` on `main`.
