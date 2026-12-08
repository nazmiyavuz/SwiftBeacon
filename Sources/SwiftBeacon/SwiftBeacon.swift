//
//  SwiftBeacon.swift
//
//  Created by Nazmi Yavuz on 9.12.2024.
//

import Foundation
import OSLog

/// A lightweight logger for local development diagnostics.
///
/// Call a severity method on an instance to log a message with the caller's filename,
/// line number, and function. Pass `shouldLogContext: false` to omit that context.
///
/// ```swift
/// let logger = SwiftBeacon()
/// logger.info("Application started")
/// ```
///
/// When the SwiftBeacon target is compiled with `DEBUG`, each method evaluates its
/// message once and attempts output. Without `DEBUG`, all eight methods are silent
/// and skip message evaluation and formatting. Keep required work outside logging expressions.
///
/// On supported macOS versions and iOS 15 or later, messages go to Apple's unified
/// logging system. On iOS 12–14, the fallback prints plain text without OSLog privacy redaction.
/// Checked `Sendable` conformance lets you pass a logger between actors.
public struct SwiftBeacon: Sendable {
    
    private var subsystem = Bundle.main.bundleIdentifier
    
    private var _logName: String? = nil
    
    /// Creates a logger that uses the default `"SwiftBeacon"` category for unified logging.
    public init() {
        _logName = nil
    }
    
    /// Creates a logger with a category you can use to filter unified log entries.
    ///
    /// This initializer is available on iOS 15 and later and on all supported macOS versions.
    ///
    /// - Parameter logName: The category name. If omitted or `nil`, the category is `"SwiftBeacon"`.
    @available(macOS 10.15, iOS 15.0, *)
    public init(logName: String? = nil) {
        _logName = logName
    }
    
    @available(macOS 10.15, iOS 15.0, *)
    private var logName: String {
        _logName ?? "SwiftBeacon"
    }
    
    @available(macOS 10.15, iOS 15.0, *)
    fileprivate var logger: Logger {
        .init(subsystem: subsystem ?? "", category: logName)
    }
    
    func handleLog(
        level: LogLevel,
        message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        context: Context
    ) {
        // Keep message evaluation and formatting inside the guard so disabled calls skip both.
        #if DEBUG
        let logComponents = ["[\(level.prefix)", "\(message())]"]
        
        var fullString = logComponents.joined(separator: " ")
        if shouldLogContext {
            fullString += " → \(context.description)"
        }
        if #available (macOS 10.15, iOS 15.0, *) {
            handleLog(level: level, message: fullString)
        } else {
            print(fullString)
        }
        #endif
    }
    
    @available(macOS 10.15, iOS 15.0, *)
    func handleLog(
        level: LogLevel,
        message: String
    ) {
        #if DEBUG
        switch level {
        case .trace:    logger.trace("\(message)")
        case .debug:    logger.debug("\(message)")
        case .info:     logger.info("\(message)")
        case .notice:   logger.notice("\(message)")
        case .warning:  logger.warning("\(message)")
        case .error:    logger.error("\(message)")
        case .critical: logger.critical("\(message)")
        case .fault:    logger.fault("\(message)")
        }
        #endif
    }
}
