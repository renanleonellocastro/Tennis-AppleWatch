# Testing

Three layers, each run by CI on every pull request.

## Unit tests (`Tests/`)

Swift Testing suites for every package:

* `TennisCoreTests`: scoring in every format, advantage and no advantage,
  tie breaks, change of ends, serve side, pressure points, corrections
  (undo, undo game, give a game), statistics and practice blocks. Matches
  are written as short scripts such as `"mmmm oooo"`.
* `TennisShareTests`: the bit fields of the setup and entry words, delta
  columns, base64url and the whole link, read back with a plain inflater.
* `TennisKitTests`: match and practice sessions on fake ports (a stepping
  clock, an in memory store, recorded haptics and the simulated workout
  recorder), the scoreboard, the ending menu, the report pages, the
  adapters and the string catalog.
* `SourceRulesTests`: the code rules themselves.

Coverage is 100% of lines and regions for the four packages, enforced by
`make check`.

## Link compatibility (`Tests/Viewer/`)

`share-fixtures` builds random but legal matches in every format, with
faults, undos and every ending, plus a practice, and prints their share
links. A Node test decodes each link with `share.js` of the web report and
rebuilds the report with `model.js`, then checks the score, the winner, all
30 statistics, the point log, the heart rate series, the names and the
language. Each match also carries a GPS route on a court turned to a
different angle: the court track in the link must match, within a
decimeter, what the viewer's own `fitToCourt` makes of the same route. The viewer is cloned at a pinned commit (`VIEWER_REF` in the
`Makefile`), so a change in the viewer is a deliberate update.

## User interface tests (`UITests/`)

XCUITest on a watch simulator, with the simulated workout recorder
(`-uiTesting`), from the home screen:

* score a point and its ending; an out and where it went;
* a fault, the second serve ball and undo;
* end a match, save it and get the share link;
* a practice: count, next block, end and save.

CI runs them twice: on the oldest and on the newest watchOS simulator the
runner has (`make test WATCH_RUNTIME=oldest`). Xcode 27 can no longer
download watchOS 9 or 10 simulators, so the lowest runtime is tested on a
real watch (see the release checklist).

`ScreenshotTests` opens made up scenes (`-demo <scene>`) and writes the
screenshots of `docs/images` when `make screenshots` asks for them.

## On a real watch

Apple Health, GPS, haptics and the double tap gesture only exist on a real
watch. The steps are in [RELEASE_CHECKLIST.md](RELEASE_CHECKLIST.md).
