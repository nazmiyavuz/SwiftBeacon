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
/// message once and attempts output through Apple's `Logger`. Without `DEBUG`, all
/// eight methods are silent and skip message evaluation and formatting. Keep required
/// work outside logging expressions.
///
/// Checked `Sendable` conformance lets you pass a logger between actors.
public struct SwiftBeacon: Sendable {
    
    /// Shared immutable logger that uses the default `"SwiftBeacon"` category.
    ///
    /// Prefer this when you want a convenient default instance. Create a separate
    /// `SwiftBeacon(logName:)` when you need an independent named category, or pass
    /// any `SwiftBeacon` value—including ``shared``—as `any Beaconable` for injection.
    public static let shared = SwiftBeacon()
    
    private let subsystem = Bundle.main.bundleIdentifier
    
    private let _logName: String?
    
    /// Creates a logger that uses the default `"SwiftBeacon"` category for unified logging.
    public init() {
        _logName = nil
    }
    
    /// Creates a logger with a category you can use to filter unified log entries.
    ///
    /// - Parameter logName: The category name. If omitted or `nil`, the category is `"SwiftBeacon"`.
    public init(logName: String? = nil) {
        _logName = logName
    }
    
    private var logName: String {
        _logName ?? "SwiftBeacon"
    }
    
    private var logger: Logger {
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
        handleLog(level: level, message: fullString)
        #endif
    }
    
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
