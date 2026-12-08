//
//  SwiftBeacon+Beaconable.swift
//  SwiftBeacon
//
//  Created by Nazmi Yavuz on 9.12.2024.
//

import Foundation

extension SwiftBeacon: Beaconable {
    
    /// Logs a fine-grained detail about the flow of execution.
    ///
    /// - Parameters:
    ///   - message: The message autoclosure, evaluated only when SwiftBeacon is compiled with `DEBUG`.
    ///   - shouldLogContext: Whether to append source context. Defaults to `true`.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    public func trace(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool = true,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        let context = Context(file: file, function: function, line: line)
        handleLog(
            level: .trace,
            message: message(),
            shouldLogContext: shouldLogContext,
            context: context
        )
    }
    
    /// Logs diagnostic information useful while debugging.
    ///
    /// - Parameters:
    ///   - message: The message autoclosure, evaluated only when SwiftBeacon is compiled with `DEBUG`.
    ///   - shouldLogContext: Whether to append source context. Defaults to `true`.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    public func debug(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool = true,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        let context = Context(file: file, function: function, line: line)
        handleLog(
            level: .debug,
            message: message(),
            shouldLogContext: shouldLogContext,
            context: context
        )
    }
    
    /// Logs an informational event during normal operation.
    ///
    /// - Parameters:
    ///   - message: The message autoclosure, evaluated only when SwiftBeacon is compiled with `DEBUG`.
    ///   - shouldLogContext: Whether to append source context. Defaults to `true`.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    public func info(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool = true,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        let context = Context(file: file, function: function, line: line)
        handleLog(
            level: .info,
            message: message(),
            shouldLogContext: shouldLogContext,
            context: context
        )
    }
    
    /// Logs a noteworthy event, such as a change in application state.
    ///
    /// - Parameters:
    ///   - message: The message autoclosure, evaluated only when SwiftBeacon is compiled with `DEBUG`.
    ///   - shouldLogContext: Whether to append source context. Defaults to `true`.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    public func notice(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool = true,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        let context = Context(file: file, function: function, line: line)
        handleLog(
            level: .notice,
            message: message(),
            shouldLogContext: shouldLogContext,
            context: context
        )
    }
    
    /// Logs a potential problem or unexpected condition.
    ///
    /// - Parameters:
    ///   - message: The message autoclosure, evaluated only when SwiftBeacon is compiled with `DEBUG`.
    ///   - shouldLogContext: Whether to append source context. Defaults to `true`.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    public func warning(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool = true,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        let context = Context(file: file, function: function, line: line)
        handleLog(
            level: .warning,
            message: message(),
            shouldLogContext: shouldLogContext,
            context: context
        )
    }
    
    /// Logs a failed operation or recoverable error.
    ///
    /// - Parameters:
    ///   - message: The message autoclosure, evaluated only when SwiftBeacon is compiled with `DEBUG`.
    ///   - shouldLogContext: Whether to append source context. Defaults to `true`.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    public func error(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool = true,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        let context = Context(file: file, function: function, line: line)
        handleLog(
            level: .error,
            message: message(),
            shouldLogContext: shouldLogContext,
            context: context
        )
    }
    
    /// Logs a serious failure that needs prompt attention.
    ///
    /// - Parameters:
    ///   - message: The message autoclosure, evaluated only when SwiftBeacon is compiled with `DEBUG`.
    ///   - shouldLogContext: Whether to append source context. Defaults to `true`.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    public func critical(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool = true,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        let context = Context(file: file, function: function, line: line)
        handleLog(
            level: .critical,
            message: message(),
            shouldLogContext: shouldLogContext,
            context: context
        )
    }
    
    /// Logs a severe or unexpected failure, such as a violated invariant.
    ///
    /// - Parameters:
    ///   - message: The message autoclosure, evaluated only when SwiftBeacon is compiled with `DEBUG`.
    ///   - shouldLogContext: Whether to append source context. Defaults to `true`.
    ///   - file: The source file. Defaults to the caller's file.
    ///   - line: The source line number. Defaults to the caller's line.
    ///   - function: The function name. Defaults to the caller's function.
    public func fault(
        _ message: @autoclosure () -> Any,
        shouldLogContext: Bool = true,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        let context = Context(file: file, function: function, line: line)
        handleLog(
            level: .fault,
            message: message(),
            shouldLogContext: shouldLogContext,
            context: context
        )
    }
    
}
