//
//  RecordingBeacon.swift
//  SwiftBeaconExample
//
//  Example-only Beaconable mock for dependency-injection demos.
//  Records invocations locally; this is not Apple unified logging output.
//

import SwiftBeacon

/// Records logging calls for the Injection demonstration.
///
/// Custom `Beaconable` conformers define their own evaluation behavior.
/// SwiftBeacon's Debug-only contract does not apply to this mock; message
/// expressions are evaluated when a requirement records them.
final class RecordingBeacon: Beaconable {
    struct Record: Equatable, Identifiable {
        let id: Int
        let method: String
        let message: String
    }

    private(set) var records: [Record] = []
    private var nextID = 1

    var invocationCount: Int { records.count }

    func reset() {
        records.removeAll()
        nextID = 1
    }

    private func record(_ method: String, _ message: @autoclosure () -> Any) {
        let entry = Record(id: nextID, method: method, message: "\(message())")
        nextID += 1
        records.append(entry)
    }

    func trace(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        record("trace", message())
    }

    func debug(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        record("debug", message())
    }

    func info(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        record("info", message())
    }

    func notice(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        record("notice", message())
    }

    func warning(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        record("warning", message())
    }

    func error(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        record("error", message())
    }

    func critical(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        record("critical", message())
    }

    func fault(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        record("fault", message())
    }
}
