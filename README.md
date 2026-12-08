# SwiftBeacon

SwiftBeacon is a lightweight Swift logging library for application development and local diagnostics on iOS and macOS. It provides eight severity levels, lazy message evaluation, and automatic source context. It uses Apple's unified logging on supported systems and has no external dependencies.

## Installation

SwiftBeacon is distributed through [Swift Package Manager](https://www.swift.org/documentation/package-manager/). It requires Swift tools 6.0 or later and supports iOS 12+ and macOS 12+.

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

**Version note:** This README describes the current source. If SwiftPM resolves `1.0.1`, Release builds suppress output but still evaluate and format messages. Release message laziness, checked `Sendable` conformance, and the `Beaconable` convenience methods were added after that tag.

## Usage

Create a logger where you need it. `SwiftBeacon()` uses the default category `"SwiftBeacon"` on the unified logging path.

```swift
import SwiftBeacon

let logger = SwiftBeacon()
logger.debug("Application started")
```

On iOS 15+ and all supported macOS versions, use `logName` to choose a category you can filter by:

```swift
if #available(iOS 15.0, *) {
    let uiDesignLogger = SwiftBeacon(logName: "uiDesign")
    uiDesignLogger.info("Layout updated")
}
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

By default, SwiftBeacon appends the caller's filename (without directories), line number, and function name. For example, the context portion of a formatted message might read ` → App.swift:42 start()`. To omit it for one call:

```swift
logger.info("Application started")
logger.info("Application started", shouldLogContext: false)
```

## Debug and Release behavior

Logging depends on whether `DEBUG` is defined **when the SwiftBeacon library target is compiled**. Under standard SwiftPM configurations:

- **Debug:** All eight methods evaluate the message expression once, format it, include source context when enabled, and attempt output. A logging tool's filters and privacy settings can affect what you see.
- **Release:** None of the eight methods evaluate or format the message, emit output, or print source context. This includes `error`, `critical`, and `fault`.

There is no runtime switch to enable Release logging. Custom build configurations may define `DEBUG` differently; the compilation condition, not the configuration name, determines the behavior.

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

## Privacy and local logging

**Apple unified logging.** The implementation checks `#available(macOS 10.15, iOS 15.0, *)`. Within the package's supported platforms, that routes Debug output to Apple's `Logger` on macOS 12+ and iOS 15+. SwiftBeacon passes the entire formatted line, including any source context, as a single interpolated `String` with no explicit privacy setting. The text may be redacted under Apple's logging policies. SwiftBeacon does not offer per-message privacy controls.

**Legacy fallback.** On iOS 12–14, the Debug branch calls `print` with the formatted line. This is plain-text output with no OSLog privacy redaction. This describes the source path; it has not been verified on those older runtimes.

SwiftBeacon itself does not send logs to a server, include networking, collect analytics or telemetry, or maintain its own persistent log storage. No account or API key is required. The operating system may retain unified log records under its own policies.

Local, Debug-only logging is not a privacy guarantee. Do not log passwords, authentication tokens, API secrets, personal information, payment information, or other sensitive application data.

## Author

nazmiyavuz, nazmiyavuz@gmail.com

## License

SwiftBeacon is available under the MIT license. See the LICENSE file for more info.
