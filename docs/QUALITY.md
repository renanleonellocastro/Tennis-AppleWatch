# Quality bar

These rules apply to the production code: the packages in `Sources/` and the
watch app in `App/Sources/`. Tests follow the naming and single
responsibility rules too.

## Rules

1. **Short functions.** Every function, initializer, subscript and computed
   property body has at most 10 lines. Blank lines and comment only lines do
   not count. To fit, extract well named helpers or small views; never chain
   statements to cheat the count.
2. **One type per file**, and the file is named after it. Extensions that add
   a conformance live in `Type+Conformance.swift`.
3. **All of SOLID.** The rules of tennis know nothing about Apple
   frameworks; sessions depend on ports (`WorkoutRecorder`, `MatchStore`,
   `PreferenceStore`, `HapticPlayer`, `TimeSource`) and the app plugs in the
   real adapters at its composition root (`AppEnvironment`).
4. **Meaningful names.** No abbreviations beyond the universal ones; booleans
   read as predicates; functions are verbs, types are nouns.
5. **No dead code, no commented out code, no duplicated logic, no magic
   strings.** Text the user sees always comes from `TextKey` and the string
   catalogs.
6. **Comments explain why**, never what.
7. **Value types by default.** The engine, the statistics and the share
   snapshot are structs; only the observable sessions are classes.

## How it is enforced

`make check` runs:

1. `swift test --enable-code-coverage`: every unit and integration test.
2. `source-rules coverage`: 100% of lines and regions of `TennisCore`,
   `TennisShare`, `TennisKit` and `SourceRules`. There is no exception list.
3. `source-rules functions`: no body over 10 lines in `Sources/` and
   `App/Sources/`.
4. `source-rules types`: one type per file, named after it, in every Swift
   folder.
5. `source-rules strings`: the six catalogs hold the same keys as the
   English one and no empty text; a unit test holds the English catalog to
   `TextKey`.
6. The web report test: the share links the Swift code builds are decoded
   by the viewer of the Garmin version, which must read the same score,
   winner and statistics.

`make test` builds the watch app and runs the user interface tests.
