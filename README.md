# SwiftBeacon

[![apple](https://img.shields.io/badge/platform-iOS-181717?style=plastic&logo=apple&color=lightgray)](https://developer.apple.com/)
[![swift](https://img.shields.io/badge/swift-6.0-181717?style=plastic&logo=swift&color=orange)](https://developer.apple.com/swift/)

A lightweight library to log your codes and errors safely.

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

## Usage

In AppDelegate.swift or any public level you should add the following code:

- if iOS 15.0 or higher you can add logName so you are able to filter your logs. The **logName** parameter is optional. Its default value is `nil`.

```swift
import SwiftBeacon

let uiDesignLogger = SwiftBeacon(logName: "uiDesign")
```

- if you use the version which is lesser than iOS 15.0 you should add the following code.

```swift
import SwiftBeacon

let logger = SwiftBeacon()
```

Then you can log your code safely by using the following code:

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

## Author

nazmiyavuz, nazmiyavuz@gmail.com

## License

SwiftBeacon is available under the MIT license. See the LICENSE file for more info.
