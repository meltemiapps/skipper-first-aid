#!/bin/zsh
# English App Store screenshots with simctl: 6.9" iPhone, 6.3" iPhone, 13" iPad.
# Usage: tools/screenshots.sh   (run from anywhere; builds first, writes to Screenshots/)
set -euo pipefail
cd "${0:A:h}/.."
BUNDLE=com.meltemiapps.skipperfirstaid
DEVICES=("iPhone 17 Pro Max:6.9-iphone" "iPhone 17 Pro:6.3-iphone" "iPad Pro 13-inch (M5):13-ipad")
SCENES=(
  "01-welcome:-uiTestReset"
  "02-home:-hasAcknowledgedDisclaimer YES"
  "03-lesson:-hasAcknowledgedDisclaimer YES -startTab learn -startLesson cpr.adult"
  "04-quick-reference:-hasAcknowledgedDisclaimer YES -startTab quickRef"
  "05-quiz:-hasAcknowledgedDisclaimer YES -startTab quiz"
)

xcodebuild build -project SkipperFirstAid.xcodeproj -scheme SkipperFirstAid \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath build/DerivedData -quiet
APP=build/DerivedData/Build/Products/Debug-iphonesimulator/SkipperFirstAid.app

for entry in $DEVICES; do
  name=${entry%%:*}; folder=${entry##*:}
  # A dedicated English (UK) simulator per size, so the status-bar date is in English
  # whatever language your everyday simulators use. Created on first run.
  shot="SFA Shots $name"
  udid=$(xcrun simctl list devices available | grep -F "    $shot (" | head -1 | sed -E 's/.*\(([0-9A-F-]{36})\).*/\1/' || true)
  if [[ -z $udid ]]; then
    udid=$(xcrun simctl create "$shot" "$name")
    xcrun simctl boot "$udid"; xcrun simctl bootstatus "$udid" -b >/dev/null
    xcrun simctl spawn "$udid" defaults write -g AppleLanguages -array en-GB
    xcrun simctl spawn "$udid" defaults write -g AppleLocale en_GB
    xcrun simctl shutdown "$udid"
  fi
  xcrun simctl boot "$udid" 2>/dev/null || true
  xcrun simctl bootstatus "$udid" -b >/dev/null
  xcrun simctl status_bar "$udid" override --time "9:41" --dataNetwork wifi --wifiBars 3 \
    --cellularMode active --cellularBars 4 --batteryState charged --batteryLevel 100
  xcrun simctl ui "$udid" appearance dark
  xcrun simctl install "$udid" "$APP"
  mkdir -p "Screenshots/$folder"
  for scene in $SCENES; do
    file=${scene%%:*}; args=(${(z)${scene#*:}})
    xcrun simctl terminate "$udid" $BUNDLE 2>/dev/null || true
    xcrun simctl launch "$udid" $BUNDLE -AppleLanguages "(en)" -AppleLocale en_GB $args >/dev/null
    sleep 8
    xcrun simctl io "$udid" screenshot "Screenshots/$folder/$file.png" >/dev/null 2>&1
    echo "Screenshots/$folder/$file.png"
  done
  xcrun simctl terminate "$udid" $BUNDLE 2>/dev/null || true
  xcrun simctl status_bar "$udid" clear
  xcrun simctl shutdown "$udid"
done
