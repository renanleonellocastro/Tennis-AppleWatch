#!/usr/bin/env bash
# Prints the name of the newest Apple Watch Series simulator installed.
xcrun simctl list devices available | grep -E "Apple Watch Series [0-9]+ \(4[0-9]mm\)" | tail -1 | sed -E "s/^ *//; s/ \([0-9A-F-]{36}\).*$//"
