# SwiftBeacon Example Application

An iOS SwiftUI sample that exercises the current SwiftBeacon checkout through three tabs:

- **Playground** — interactive severity logging with shared, default, and named loggers
- **Evaluation** — real `@autoclosure` message evaluation and formatting counters
- **Injection** — `any Beaconable` dependency injection with shared, named, and mock loggers

This example always builds against the SwiftBeacon package at the repository root. It does **not** download a published release from GitHub.

## Requirements

- Xcode 16.4 (or a compatible toolchain that can open the project)
- iOS 15.0 deployment target
- A macOS host that can build for the iOS Simulator

## Open the project

1. Clone or open this repository checkout.
2. In Xcode, open **`Examples/SwiftBeaconExample/SwiftBeaconExample.xcodeproj`**.
3. Select the shared scheme **Beacon(Dev)** (Debug) or **Beacon(Prod)** (Release). Prefer **Beacon(Dev)** for day-to-day work.
4. Choose an iOS Simulator destination and run.

Prefer the `.xcodeproj`. The example already references the local package via `XCLocalSwiftPackageReference` (`../../`). Opening the package root (`Package.swift`) and the example project at the same time can produce an “already opened from another project” conflict.

### Local Swift Package integration

The Xcode project depends on the **SwiftBeacon** library product from the parent repository (`../../`). Changing library sources in `Sources/SwiftBeacon` and rebuilding the example uses your current working tree—not a tagged Swift Package Manager version.

## Playground

Configure a logger mode (Shared / Default / Named), edit the message, toggle source context, and tap any of the eight severity buttons. Each tap records an **attempted** logging call. Whether unified logging output appears depends on how the **library** target was compiled (`DEBUG`) and on Console filters.

Named categories must be non-empty before Apply or logging. The named `SwiftBeacon` instance is reused until the applied category changes.

Use **Copy Code** for an equivalent consumer snippet. Escape handling keeps multiline messages and quotes valid inside a Swift string literal.

## Lazy evaluation

The Evaluation tab passes a real message-producing expression into `SwiftBeacon.shared.info`. Counters show:

- Logging attempts (always increase when you tap Execute)
- Message evaluations (increase only when SwiftBeacon evaluates the autoclosure)
- Custom description evaluations (increase only when SwiftBeacon formats a `CustomStringConvertible` payload)

The Application Build label describes the **example app** target. SwiftBeacon’s gate is the `DEBUG` condition on the **library** target. Rebuild or run Debug versus Release to compare counter behavior. There is no in-app Debug/Release switch.

## Dependency injection

`ExampleService` depends on `any Beaconable`, not a concrete `SwiftBeacon` type. Inject:

- `SwiftBeacon.shared`
- A reused `SwiftBeacon(logName: "Service")`
- `RecordingBeacon` (example-only mock)

**Mock logger records** are local captures inside the example app. They are not Apple unified logging output. Custom `Beaconable` conformers define their own evaluation rules; SwiftBeacon’s Debug-only contract does not apply to the mock.

## Debug and Release behavior

Under standard package build configurations:

| Configuration | Attempts (per Execute) | Message evaluations | Description evaluations |
| ------------- | ---------------------: | ------------------: | ----------------------: |
| Debug         |                     +1 |                  +1 |                      +1 |
| Release       |                     +1 |                   0 |                       0 |

Attempted calls are not the same as confirmed unified logging output. Release app builds still invoke SwiftBeacon; the library remains silent when compiled without `DEBUG`.

## Observing unified logging

- Run from Xcode and watch the debug console.
- Or use Console.app and filter by process `SwiftBeaconExample`, the app’s bundle identifier, or a named logger category.

## Application icon

The example uses the approved SwiftBeacon pastel beacon icon in the single-size iOS App Icon slot:

`SwiftBeaconExample/Assets.xcassets/AppIcon.appiconset/AppIcon.png`

Xcode 16.4 generates the required icon sizes at build time. The same artwork is used for repository branding at [`../../Assets/SwiftBeacon.png`](../../Assets/SwiftBeacon.png).

## Screenshots

Verified Simulator captures in [`Screenshots/`](Screenshots/):

| File                                                                   | Description                      |
| ---------------------------------------------------------------------- | -------------------------------- |
| [`iphone-playground.png`](Screenshots/iphone-playground.png)           | Playground tab on iPhone (light) |
| [`iphone-playground-dark.png`](Screenshots/iphone-playground-dark.png) | Playground tab on iPhone (dark)  |
| [`ipad-playground.png`](Screenshots/ipad-playground.png)               | Playground tab on iPad (light)   |

Still needed for manual capture (UI automation unavailable in this environment):

- `iphone-evaluation.png`
- `iphone-injection.png`
