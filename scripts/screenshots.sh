#!/usr/bin/env bash
# Takes the screenshots of the README and the store on two watch sizes, in
# English and Portuguese, through the ScreenshotTests user interface test.
# Usage: scripts/screenshots.sh [output folder]
set -euo pipefail
mkdir -p "${1:-docs/images}"
OUT="$(cd "${1:-docs/images}" && pwd)"
SIZES=("42mm:Apple Watch Series 12 (42mm)" "49mm:Apple Watch Ultra 4 (49mm)")
for size in "${SIZES[@]}"; do
  label="${size%%:*}"; device="${size#*:}"
  xcrun simctl boot "$device" 2>/dev/null || true
  xcrun simctl status_bar "$device" override --time "9:41" 2>/dev/null || true
  for lang in en pt; do
    TEST_RUNNER_SCREENSHOT_DIR="$OUT" TEST_RUNNER_SCREENSHOT_LANG="$lang" \
    TEST_RUNNER_SCREENSHOT_PREFIX="$lang-$label" \
    xcodebuild test -project Tennis.xcodeproj -scheme Tennis -quiet \
      -destination "platform=watchOS Simulator,name=$device" -derivedDataPath .build/xcode \
      CODE_SIGNING_ALLOWED=NO -only-testing:TennisUITests/ScreenshotTests
  done
done
