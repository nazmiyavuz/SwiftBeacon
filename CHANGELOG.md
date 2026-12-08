# Changelog

All notable changes to SwiftBeacon are documented here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and version numbers follow
[Semantic Versioning](https://semver.org/).

Before tagging, move the release notes from `Unreleased` to `## [MAJOR.MINOR.PATCH] - YYYY-MM-DD`
and confirm CI has passed on `main` for that commit. SwiftPM can discover a pushed tag
even if GitHub Release publication fails.

## [Unreleased]

## [2.0.0] - 2026-12-08

**Full changelog:** [Changes since 1.0.1](https://github.com/nazmiyavuz/SwiftBeacon/compare/1.0.1...2.0.0).

### Added

- Checked `Sendable` conformance on `SwiftBeacon`.
- Shared immutable logger instance (`SwiftBeacon.shared`).
- `Beaconable` convenience methods that capture the caller's source context.
- Swift Testing regression suite covering Debug and Release message evaluation.
- SwiftUI example application with Playground, Evaluation, and Injection demonstrations.
- Continuous integration on `main` and `development` (library Debug/Release tests, generic iOS Simulator library build, and example application Debug/Release builds).
- Automated GitHub Release publishing for stable semantic version tags after verification.

### Changed

- Standard Swift Package Manager directory structure (`Sources/` and `Tests/`).
- Minimum iOS deployment target raised to 15.0 (iPadOS follows the iOS floor). macOS remains 12.0.
- Unified logging always uses Apple's `Logger` on supported platforms.
- Public API documentation refined for severity levels, initializers, `shared`, and Debug-only evaluation.
- README and installation documentation updated for Swift tools 6.0, SPM-only distribution, and Release laziness.

### Fixed

- Unnecessary message evaluation and formatting in builds without `DEBUG` (including standard Release). Keep required side effects outside logging expressions.
- Incorrect or outdated documentation about availability branching, CocoaPods, and Release behavior.

### Removed

- CocoaPods distribution (`SwiftBeacon.podspec` and the CocoaPods example project).
- Legacy plain-text `print` logging fallback.
- Obsolete Travis CI configuration.

## [1.0.1] - 2025-01-25

**Full changelog:** [Changes since 1.0.0](https://github.com/nazmiyavuz/SwiftBeacon/compare/1.0.0...1.0.1).

## [1.0.0] - 2024-12-09

**Full changelog:** [Commit history through 1.0.0](https://github.com/nazmiyavuz/SwiftBeacon/commits/1.0.0).
