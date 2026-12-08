# Changelog

All notable changes to SwiftBeacon are documented here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and version numbers follow
[Semantic Versioning](https://semver.org/).

Before tagging, move the release notes from `Unreleased` to `## [MAJOR.MINOR.PATCH] - YYYY-MM-DD`
and confirm CI has passed on `main` for that commit. SwiftPM can discover a pushed tag
even if GitHub Release publication fails.

## [Unreleased]

### Added

- `SwiftBeacon.shared` provides an immutable default logger instance for convenient logging without creating a separate instance.
- `SwiftBeacon` has compiler-checked `Sendable` conformance.
- `Beaconable` convenience methods capture the caller's source context when logging through the protocol.
- A Swift Testing regression suite and GitHub Actions CI check Debug and Release behavior. CI also compiles the package for a generic iOS Simulator.
- Stable version tags can publish a GitHub Release with curated and GitHub-generated notes after the tagged source passes verification.

### Changed

- The package uses SwiftPM's standard `Sources` and `Tests` layout.
- The minimum iOS deployment target is 15.0. Apps that still target iOS 12–14 cannot adopt this unreleased line without raising their own deployment floor.
- Debug logging always uses Apple's `Logger`. Legacy availability branching around the logging backend has been removed.
- The README documents the `DEBUG` compilation condition, lazy message evaluation, and OSLog privacy behavior for the current Logger-only backend.

### Fixed

- SwiftBeacon no longer evaluates or formats message expressions in builds without `DEBUG`, including standard Release builds. Move any required side effects out of logging calls.
- API documentation now describes the severity levels and initializer availability accurately.

### Removed

- CocoaPods distribution and the legacy example project. CocoaPods consumers must migrate to Swift Package Manager to adopt the upcoming release.
- The obsolete Travis CI configuration.
- The legacy plain-text `print` fallback previously used when unified logging was treated as unavailable.

## [1.0.1] - 2025-01-25

**Full changelog:** [Changes since 1.0.0](https://github.com/nazmiyavuz/SwiftBeacon/compare/1.0.0...1.0.1).

## [1.0.0] - 2024-12-09

**Full changelog:** [Commit history through 1.0.0](https://github.com/nazmiyavuz/SwiftBeacon/commits/1.0.0).
