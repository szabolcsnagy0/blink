# Blink

A macOS menu bar app that reminds you to look away from the screen: every 20 minutes, rest your eyes for 20 seconds. It adapts to what you are doing, so a break doesn't cover your meeting or count down while the screen is locked. Written in Swift 6 with no dependencies.

![A break shown as a full screen overlay with a countdown](docs/overlay.jpg)

## Features

- A break shows as a full screen overlay, or as a small pill under the menu bar. Skip it with a click, or with Esc on the overlay.
- Choose what happens when the screen is locked, the camera or microphone is in use, or an app is fullscreen: no change, pause the timer, show a pill, or show an overlay.
- Pause for 30 minutes, an hour, or until tomorrow.
- Optionally pause a fullscreen Chrome video during an overlay and resume it afterwards.
- Breaks are hidden from screen sharing. This was tested with ScreenCaptureKit on macOS 26; Apple does not guarantee it for every capture method.
- Nothing leaves your Mac: the app makes no network connections.

![The same break as a pill](docs/pill.jpg)

## Install

Requires macOS 15 or later on Apple silicon.

1. Download `Blink.zip` from the [latest release](https://github.com/szabolcsnagy0/blink/releases/latest), unzip it and move `Blink.app` to Applications.
2. Open it. macOS blocks it the first time, because the app is not notarized by Apple.
3. Go to System Settings > Privacy & Security, scroll down and click Open Anyway.

Blink then appears as an eye in the menu bar. Timing, style and rules are under Settings.

To pause Chrome videos, turn the option on in Settings while Chrome is running, allow Blink to control Chrome when macOS asks, and turn on View > Developer > Allow JavaScript from Apple Events in Chrome. It only works when the break is an overlay, so change the fullscreen rule from "Show pill" to "Show overlay".

## Build from source

Requires the Command Line Tools or Xcode, version 26 or later.

```
make test     # unit tests
make app      # build/Blink.app
make install  # build, copy to /Applications and launch
```

Run `make cert` once before installing if you use the Chrome option. It creates a local signing identity, so macOS remembers the permission across rebuilds.

## How it works

- `Sources/BlinkCore` holds the timing rules as a value type: events go in, a new state and what to show come out. It uses no timers or system calls, so the tests can run a 20 minute interval in no time.
- `Sources/Blink` is the app around it. Once a second it reads the system signals, passes them to the core and draws the result, with AppKit for the windows and SwiftUI for their content.

Camera and microphone use is read from device properties that say whether a device is running, so Blink needs no permission for it and never sees or hears anything.

## Known limits

- A headset that is both microphone and speaker can count as "in use" while it only plays music.
- Videos embedded in another site are not paused, only those on the page itself.
- Screen lock is detected through system notifications that Apple does not document.

## Licence

[MIT](LICENSE)
