//
//  Beaconable.swift
//  SwiftBeacon
//
//  Created by Nazmi Yavuz on 9.12.2024.
//

import Foundation

/// An interface for logging messages at eight severity levels.
///
/// Accept `any Beaconable` or a generic `Beaconable` parameter to inject a logger.
/// Each requirement takes an explicit context flag, file, line, and function. The
/// convenience overloads request context by default and supply the original call site.
///
/// Conformers decide whether to evaluate a message, how to format it, and where to
/// send it. The protocol does not require `Sendable` conformance or prescribe a build
/// configuration, logging backend, or privacy policy. For the concrete logger's
/// Debug-only behavior, see ``SwiftBeacon``.
public protocol Beaconable {
    /// Reports a fine-grained detail about the flow of execution.
    ///
    /// - Parameters:
    ///   - message: The message expression, supplied as an autoclosure.
    ///   - shouldLogContext: Whether the caller requests source context.
    ///   - file: The source file associated with the call.
    ///   - line: The line number in that file.
    ///   - function: The function associated with the call.
    func trace(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        file: String,
        line: Int,
        function: String
    )
    
    /// Reports diagnostic information useful while debugging.
    ///
    /// - Parameters:
    ///   - message: The message expression, supplied as an autoclosure.
    ///   - shouldLogContext: Whether the caller requests source context.
    ///   - file: The source file associated with the call.
    ///   - line: The line number in that file.
    ///   - function: The function associated with the call.
    func debug(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        file: String,
        line: Int,
        function: String
    )
    
    /// Reports an informational event during normal operation.
    ///
    /// - Parameters:
    ///   - message: The message expression, supplied as an autoclosure.
    ///   - shouldLogContext: Whether the caller requests source context.
    ///   - file: The source file associated with the call.
    ///   - line: The line number in that file.
    ///   - function: The function associated with the call.
    func info(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        file: String,
        line: Int,
        function: String
    )
    
    /// Reports a noteworthy event, such as a change in application state.
    ///
    /// - Parameters:
    ///   - message: The message expression, supplied as an autoclosure.
    ///   - shouldLogContext: Whether the caller requests source context.
    ///   - file: The source file associated with the call.
    ///   - line: The line number in that file.
    ///   - function: The function associated with the call.
    func notice(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        file: String,
        line: Int,
        function: String
    )
    
    /// Reports a potential problem or unexpected condition.
    ///
    /// - Parameters:
    ///   - message: The message expression, supplied as an autoclosure.
    ///   - shouldLogContext: Whether the caller requests source context.
    ///   - file: The source file associated with the call.
    ///   - line: The line number in that file.
    ///   - function: The function associated with the call.
    func warning(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        file: String,
        line: Int,
        function: String
    )
    
    /// Reports a failed operation or recoverable error.
    ///
    /// - Parameters:
    ///   - message: The message expression, supplied as an autoclosure.
    ///   - shouldLogContext: Whether the caller requests source context.
    ///   - file: The source file associated with the call.
    ///   - line: The line number in that file.
    ///   - function: The function associated with the call.
    func error(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        file: String,
        line: Int,
        function: String
    )
    
    /// Reports a serious failure that needs prompt attention.
    ///
    /// - Parameters:
    ///   - message: The message expression, supplied as an autoclosure.
    ///   - shouldLogContext: Whether the caller requests source context.
    ///   - file: The source file associated with the call.
    ///   - line: The line number in that file.
    ///   - function: The function associated with the call.
    func critical(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        file: String,
        line: Int,
        function: String
    )
    
    /// Reports a severe or unexpected failure, such as a violated invariant.
    ///
    /// - Parameters:
    ///   - message: The message expression, supplied as an autoclosure.
    ///   - shouldLogContext: Whether the caller requests source context.
    ///   - file: The source file associated with the call.
    ///   - line: The line number in that file.
    ///   - function: The function associated with the call.
    func fault(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool,
        file: String,
        line: Int,
        function: String
    )

}

// Putting shouldLogContext last distinguishes these overloads from the requirements they call.
public extension Beaconable {
    /// Forwards a trace message about the flow of execution.
    ///
    /// - Parameters:
    ///   - message: The message expression, forwarded as an autoclosure.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    ///   - shouldLogContext: Whether to request source context. Defaults to `true`.
    func trace(
        _ message: @autoclosure () -> Any, file: String = #file, line: Int = #line,
        function: String = #function, shouldLogContext: Bool = true
    ) {
        trace(message(), shouldLogContext: shouldLogContext, file: file, line: line, function: function)
    }

    /// Forwards a debug message with diagnostic information.
    ///
    /// - Parameters:
    ///   - message: The message expression, forwarded as an autoclosure.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    ///   - shouldLogContext: Whether to request source context. Defaults to `true`.
    func debug(
        _ message: @autoclosure () -> Any, file: String = #file, line: Int = #line,
        function: String = #function, shouldLogContext: Bool = true
    ) {
        debug(message(), shouldLogContext: shouldLogContext, file: file, line: line, function: function)
    }

    /// Forwards an informational message about normal operation.
    ///
    /// - Parameters:
    ///   - message: The message expression, forwarded as an autoclosure.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    ///   - shouldLogContext: Whether to request source context. Defaults to `true`.
    func info(
        _ message: @autoclosure () -> Any, file: String = #file, line: Int = #line,
        function: String = #function, shouldLogContext: Bool = true
    ) {
        info(message(), shouldLogContext: shouldLogContext, file: file, line: line, function: function)
    }

    /// Forwards a notice about a noteworthy event.
    ///
    /// - Parameters:
    ///   - message: The message expression, forwarded as an autoclosure.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    ///   - shouldLogContext: Whether to request source context. Defaults to `true`.
    func notice(
        _ message: @autoclosure () -> Any, file: String = #file, line: Int = #line,
        function: String = #function, shouldLogContext: Bool = true
    ) {
        notice(message(), shouldLogContext: shouldLogContext, file: file, line: line, function: function)
    }

    /// Forwards a warning about a potential problem or unexpected condition.
    ///
    /// - Parameters:
    ///   - message: The message expression, forwarded as an autoclosure.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    ///   - shouldLogContext: Whether to request source context. Defaults to `true`.
    func warning(
        _ message: @autoclosure () -> Any, file: String = #file, line: Int = #line,
        function: String = #function, shouldLogContext: Bool = true
    ) {
        warning(message(), shouldLogContext: shouldLogContext, file: file, line: line, function: function)
    }

    /// Forwards an error message about a failed operation.
    ///
    /// - Parameters:
    ///   - message: The message expression, forwarded as an autoclosure.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    ///   - shouldLogContext: Whether to request source context. Defaults to `true`.
    func error(
        _ message: @autoclosure () -> Any, file: String = #file, line: Int = #line,
        function: String = #function, shouldLogContext: Bool = true
    ) {
        error(message(), shouldLogContext: shouldLogContext, file: file, line: line, function: function)
    }

    /// Forwards a critical message about a failure that needs prompt attention.
    ///
    /// - Parameters:
    ///   - message: The message expression, forwarded as an autoclosure.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    ///   - shouldLogContext: Whether to request source context. Defaults to `true`.
    func critical(
        _ message: @autoclosure () -> Any, file: String = #file, line: Int = #line,
        function: String = #function, shouldLogContext: Bool = true
    ) {
        critical(message(), shouldLogContext: shouldLogContext, file: file, line: line, function: function)
    }

    /// Forwards a fault message about a severe or unexpected failure.
    ///
    /// - Parameters:
    ///   - message: The message expression, forwarded as an autoclosure.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    ///   - shouldLogContext: Whether to request source context. Defaults to `true`.
    func fault(
        _ message: @autoclosure () -> Any, file: String = #file, line: Int = #line,
        function: String = #function, shouldLogContext: Bool = true
    ) {
        fault(message(), shouldLogContext: shouldLogContext, file: file, line: line, function: function)
    }
}
