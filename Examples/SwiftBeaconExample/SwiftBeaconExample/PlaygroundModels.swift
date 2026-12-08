//
//  PlaygroundModels.swift
//  SwiftBeaconExample
//
//  Example-app-only helpers for the logging playground.
//

import SwiftBeacon
import SwiftUI

/// Example-app environment derived from the app target's `DEBUG` compilation condition.
/// Matches the Beacon(Dev) (Debug) and Beacon(Prod) (Release) schemes.
enum ExampleAppEnvironment {
    static var name: String {
        #if DEBUG
        "Dev"
        #else
        "Prod"
        #endif
    }

    static var buildConfiguration: String {
        #if DEBUG
        "Debug"
        #else
        "Release"
        #endif
    }

    static var summary: String {
        "\(name) · \(buildConfiguration)"
    }

    static var badgeColor: Color {
        #if DEBUG
        .orange
        #else
        .green
        #endif
    }
}

/// Compact Dev/Prod chip for screen headers.
struct ExampleEnvironmentBadge: View {
    var body: some View {
        Text(ExampleAppEnvironment.name)
            .font(.caption.weight(.bold))
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(ExampleAppEnvironment.badgeColor.opacity(0.18))
            .foregroundStyle(ExampleAppEnvironment.badgeColor)
            .clipShape(Capsule())
            .accessibilityLabel("\(ExampleAppEnvironment.name) environment, \(ExampleAppEnvironment.buildConfiguration)")
    }
}

enum LoggerMode: String, CaseIterable, Identifiable {
    case shared = "Shared"
    case standard = "Default"
    case named = "Named"

    var id: String { rawValue }
}

enum PlaygroundSeverity: String, CaseIterable, Identifiable {
    case trace = "Trace"
    case debug = "Debug"
    case info = "Info"
    case notice = "Notice"
    case warning = "Warning"
    case error = "Error"
    case critical = "Critical"
    case fault = "Fault"

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .trace: return "text.alignleft"
        case .debug: return "ant.fill"
        case .info: return "info.circle.fill"
        case .notice: return "bell.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .error: return "xmark.octagon.fill"
        case .critical: return "flame.fill"
        case .fault: return "bolt.horizontal.circle.fill"
        }
    }

    var tintColor: Color {
        switch self {
        case .trace: return .purple
        case .debug: return .blue
        case .info: return .green
        case .notice: return .gray
        case .warning: return .orange
        case .error: return .red
        case .critical: return .red
        case .fault: return .red
        }
    }

    /// Dispatches to the matching `Beaconable` method.
    ///
    /// Default `file` / `line` / `function` arguments are evaluated at the call site
    /// (the severity button action in `ContentView`), then forwarded explicitly so the
    /// reported source context matches that playground call site rather than this helper.
    ///
    /// The Swift code preview shows equivalent consumer usage; its implied call site is
    /// not the same as the playground button action that actually invokes SwiftBeacon.
    func log(
        with logger: any Beaconable,
        message: String,
        shouldLogContext: Bool,
        file: String = #file,
        line: Int = #line,
        function: String = #function
    ) {
        switch self {
        case .trace:
            logger.trace(message, shouldLogContext: shouldLogContext, file: file, line: line, function: function)
        case .debug:
            logger.debug(message, shouldLogContext: shouldLogContext, file: file, line: line, function: function)
        case .info:
            logger.info(message, shouldLogContext: shouldLogContext, file: file, line: line, function: function)
        case .notice:
            logger.notice(message, shouldLogContext: shouldLogContext, file: file, line: line, function: function)
        case .warning:
            logger.warning(message, shouldLogContext: shouldLogContext, file: file, line: line, function: function)
        case .error:
            logger.error(message, shouldLogContext: shouldLogContext, file: file, line: line, function: function)
        case .critical:
            logger.critical(message, shouldLogContext: shouldLogContext, file: file, line: line, function: function)
        case .fault:
            logger.fault(message, shouldLogContext: shouldLogContext, file: file, line: line, function: function)
        }
    }
}

struct LoggingAttempt: Equatable {
    let severity: PlaygroundSeverity
    let mode: LoggerMode
    let categoryDescription: String
    let includeSourceContext: Bool
    let message: String
    let timestamp: Date
}

enum SwiftSnippetEscaping {
    /// Escapes `value` so it can appear inside a Swift double-quoted string literal.
    static func stringLiteral(_ value: String) -> String {
        var escaped = ""
        escaped.reserveCapacity(value.count + 8)
        for scalar in value.unicodeScalars {
            switch scalar {
            case "\\":
                escaped += "\\\\"
            case "\"":
                escaped += "\\\""
            case "\n":
                escaped += "\\n"
            case "\r":
                escaped += "\\r"
            case "\t":
                escaped += "\\t"
            case "\0":
                escaped += "\\0"
            default:
                if scalar.value < 0x20 {
                    escaped += String(format: "\\u{%X}", scalar.value)
                } else {
                    escaped.append(String(scalar))
                }
            }
        }
        return escaped
    }
}
