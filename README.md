<p align="center">
  <img src="Assets/SwiftBeacon.png"
       alt="SwiftBeacon"
       width="128">
</p>

<h1 align="center">SwiftBeacon</h1>

<p align="center">
  Lightweight logging for Swift.
</p>

SwiftBeacon is a lightweight Swift logging library for application development and local diagnostics on iOS, iPadOS, and macOS. It provides eight severity levels, lazy message evaluation, and automatic source context. It uses Apple's unified logging and has no external package dependencies.

## Installation

SwiftBeacon is distributed through [Swift Package Manager](https://www.swift.org/documentation/package-manager/). It requires Swift tools 6.0 or later and supports iOS/iPadOS 15.0+ and macOS 12.0+.

### In Xcode

1. Select **File > Add Package Dependencies…** and enter `https://github.com/nazmiyavuz/SwiftBeacon.git`.
2. Choose **Up to Next Major Version** starting at `1.0.1`, then click **Add Package**.
3. Add the **SwiftBeacon** library product to the target that will use it.

### In another Swift package

Add this entry to the package-level `dependencies` array in your `Package.swift`:

```swift
.package(url: "https://github.com/nazmiyavuz/SwiftBeacon.git", from: "1.0.1")
```

Then add the library product to the consuming target's `dependencies` array:

```swift
.product(name: "SwiftBeacon", package: "SwiftBeacon")
```

Use `import SwiftBeacon` in that target's Swift files.

**Version note:** This README describes the current unreleased `2.0.0` source while installation snippets still pin the last published tag, `1.0.1`. Published `1.0.1` declared iOS 12+ and macOS 12+, suppressed Release _output_ while still evaluating and formatting messages, retained a plain-text fallback on older OS versions, and shipped CocoaPods. The current source raises the iOS/iPadOS minimum to 15.0, uses Apple's `Logger` only, skips Release message evaluation and formatting, and adds checked `Sendable` conformance, `Beaconable` convenience methods, and `SwiftBeacon.shared`.

**Immediately before publishing `2.0.0`:** change both installation snippets from `1.0.1` to `2.0.0` (Xcode “Up to Next Major Version” starting version and the SwiftPM `from:` version), then remove or rewrite this version note for the published release.

## Migrating from 1.x to 2.0.0

### Platform and distribution

- Raise your app’s minimum iOS/iPadOS deployment target to **15.0** if it is lower. macOS remains **12.0**.
- CocoaPods distribution is removed. Adopt Swift Package Manager using the installation steps above.
- To drop SwiftBeacon from an existing Podfile without removing other pods, delete only the SwiftBeacon line (for example `pod 'SwiftBeacon'` or a git/tag variant of that dependency), then run `pod install` so CocoaPods updates the lockfile and workspace. Leave every other `pod` entry unchanged.

### Logging behavior

- The legacy plain-text `print` fallback is gone. Debug builds use Apple’s `Logger` / unified logging exclusively.
- In builds without `DEBUG` (including standard Release), SwiftBeacon does **not** evaluate or format message expressions and does not emit output. In 1.x, Release still evaluated and formatted messages even when output was suppressed.
- Move required side effects out of logging expressions so they run in both Debug and Release:

```swift
// Avoid: logger.info(saveApplicationData())

let result = saveApplicationData()
logger.info(result)
```

### API continuity

- Existing public severity methods (`trace` through `fault`), `init()`, `init(logName:)`, `Beaconable` requirements, and `LogLevel` cases remain available for SPM consumers on supported platforms.
- `SwiftBeacon.shared` is optional convenience; existing default and named instances still work.
- Dependency injection via `any Beaconable` (and concrete `SwiftBeacon` values) remains supported. Custom conformers define their own evaluation rules; SwiftBeacon’s Debug-only contract does not apply to them automatically.

## Example Application

An iOS SwiftUI example under [`Examples/SwiftBeaconExample`](Examples/SwiftBeaconExample) demonstrates the logging playground, lazy message evaluation, and `Beaconable` dependency injection against this repository checkout. See that directory’s [README](Examples/SwiftBeaconExample/README.md) for open/run instructions. Open `SwiftBeaconExample.xcodeproj` rather than adding the package root as a second workspace document.

## Usage

Create a logger where you need it. `SwiftBeacon()` uses the default category `"SwiftBeacon"`.

```swift
import SwiftBeacon

let logger = SwiftBeacon()
logger.debug("Application started")
```

Use `logName` to choose a category you can filter by in unified logging tools:

```swift
let uiDesignLogger = SwiftBeacon(logName: "uiDesign")
uiDesignLogger.info("Layout updated")
```

`SwiftBeacon.shared` is an immutable default logger that also uses the `"SwiftBeacon"` category. It is a convenience entry point, not a mandatory singleton: create independent named instances when you need separate categories, and pass any `SwiftBeacon` value—including `shared`—as `any Beaconable` for dependency injection. Shared logging follows the same Debug and Release contract as other instances: Release builds do not evaluate or format message expressions. Accessing `shared` may still involve Swift's static initialization even when a logging call itself performs no work.

```swift
SwiftBeacon.shared.info("Application started")
SwiftBeacon.shared.debug("View appeared")
```

The concrete `SwiftBeacon` type has compiler-checked `Sendable` conformance, so an instance can cross Swift 6 actor isolation boundaries. You can also call its logging methods through `any Beaconable`. The protocol itself requires neither `Sendable` conformance nor Debug-only logging; custom conformers choose when to evaluate and emit messages.

### Logging levels

```swift
logger.trace("Trace example")
logger.debug("Debug example")
logger.info("Info example")
logger.notice("Notice example")
logger.warning("Warning example")
logger.error("Error example")
logger.critical("Critical example")
logger.fault("Fault example")
```

### Source context

By default, SwiftBeacon appends the caller's filename (without directories), line number, and function name. For example, the context portion of a formatted message might read `→ App.swift:42 start()`. To omit it for one call:

```swift
logger.info("Application started")
logger.info("Application started", shouldLogContext: false)
```

## Debug and Release behavior

Logging depends on whether `DEBUG` is defined **when the SwiftBeacon library target is compiled**. Under standard SwiftPM configurations:

- **Debug:** All eight methods evaluate the message expression once, format it, include source context when enabled, and attempt output through Apple's `Logger`. A logging tool's filters and privacy settings can affect what you see.
- **Release:** None of the eight methods evaluate or format the message, emit output, or include source context. This includes `error`, `critical`, and `fault`.

There is no runtime switch to enable Release logging. Custom build configurations may define `DEBUG` differently; the compilation condition, not the configuration name, determines the behavior. Skipping message evaluation is not a claim of absolutely zero Release overhead: ordinary Swift work such as accessing `shared` can still run.

### Lazy message evaluation

The message parameter is an `@autoclosure`: write the expression normally, and SwiftBeacon evaluates it only when logging is compiled in. In this example, a build without `DEBUG` doesn't call `generateDiagnosticReport()`:

```swift
logger.debug(generateDiagnosticReport())
```

Keep required work outside logging expressions so the application behaves correctly in both builds. Here, `generateDiagnosticReport()` and `saveApplicationData()` represent functions supplied by your application:

```swift
// Avoid: logger.info(saveApplicationData())

// Save regardless of whether logging is enabled.
let result = saveApplicationData()
logger.info(result)
```

### Optional values

The message parameter is `@autoclosure () -> Any`. Passing an `Optional` directly can trigger Swift's implicit Optional-to-`Any` coercion warning, which becomes an error when warnings are treated as errors. Cast to `Any`, or supply a non-optional fallback:

```swift
let username: String? = "Nazmi"

beacon.info(username as Any)
beacon.info(username ?? "Unknown")
```

## Privacy and local logging

**Apple unified logging.** Debug output goes to Apple's `Logger` on all supported platforms. SwiftBeacon passes the entire formatted line, including any source context, as a single interpolated `String` with no explicit privacy setting. The text may be redacted under Apple's logging policies. SwiftBeacon does not offer per-message privacy controls.

SwiftBeacon itself does not send logs to a server, include networking, collect analytics or telemetry, or maintain its own persistent log storage. No account or API key is required. The operating system may retain unified log records under its own policies.

Local, Debug-only logging is not a privacy guarantee. Do not log passwords, authentication tokens, API secrets, personal information, payment information, or other sensitive application data.

## Author

nazmiyavuz, <nazmiyavuz@gmail.com>

## License

SwiftBeacon is available under the MIT license. See the LICENSE file for more info.
