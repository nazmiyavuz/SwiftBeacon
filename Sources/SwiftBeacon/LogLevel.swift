//
//  LogLevel.swift
//
//  Created by Nazmi Yavuz on 9.12.2024.
//

import Foundation

/// The severity associated with each of SwiftBeacon's eight logging methods.
public enum LogLevel {
    /// A fine-grained detail about the flow of execution.
    case trace
    /// Diagnostic information useful while debugging.
    case debug
    /// An informational event during normal operation.
    case info
    /// A noteworthy event, such as a change in application state.
    case notice
    /// A potential problem or unexpected condition.
    case warning
    /// A failed operation or recoverable error.
    case error
    /// A serious failure that needs prompt attention.
    case critical
    /// A severe or unexpected failure, such as a violated invariant.
    case fault
    
    var prefix: String {
        switch self {
        case .trace:    return "LOGGER.TRACE 🟣"
        case .debug:    return "LOGGER.DEBUG 🔵"
        case .info:     return "LOGGER.INFO 🟢"
        case .notice:   return "LOGGER.NOTICE ⚪️"
        case .warning:  return "LOGGER.WARNING 🟠"
        case .error:    return "LOGGER.ERROR 🔴"
        case .critical: return "LOGGER.CRITICAL ❗️🧨 ♥️"
        case .fault:    return "LOGGER.FAULT ‼️💥💔"
        }
    }
}
