#!/usr/bin/env bash
# Prints the xcodebuild destination of an installed Apple Watch simulator on
# the newest watchOS runtime, or on the oldest one with `oldest`.
xcrun simctl list devices available -j | python3 -c '
import json, re, sys
pick = sys.argv[1]
devices = json.load(sys.stdin)["devices"]
runtimes = sorted((tuple(map(int, re.findall(r"\d+", key)[-2:])), key) for key in devices
                  if "watchOS" in key and devices[key])
version, key = runtimes[0] if pick == "oldest" else runtimes[-1]
print("platform=watchOS Simulator,name=%s,OS=%d.%d" % (devices[key][0]["name"], *version))
' "${1:-newest}"
