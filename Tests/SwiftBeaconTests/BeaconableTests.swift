import SwiftBeacon
import Testing

struct BeaconableTests {
    @Test(arguments: [true, false])
    func forwardsSeverityAndCallSite(shouldLogContext: Bool) {
        let expectedFile = #file
        let expectedFunction = #function
        var methods: [String] = []
        let logger: any Beaconable = ObservingBeacon { method, message, context, file, line, function in
            methods.append(method)
            #expect(context == shouldLogContext)
            #expect(file == expectedFile)
            #expect(function == expectedFunction)
            #expect(message() as? Int == line)
        }

        // The payload is the caller's line, independent of the metadata the overload forwards.
        if shouldLogContext {
            logger.trace(#line)
            logger.debug(#line)
            logger.info(#line)
            logger.notice(#line)
            logger.warning(#line)
            logger.error(#line)
            logger.critical(#line)
            logger.fault(#line)
        } else {
            logger.trace(#line, shouldLogContext: false)
            logger.debug(#line, shouldLogContext: false)
            logger.info(#line, shouldLogContext: false)
            logger.notice(#line, shouldLogContext: false)
            logger.warning(#line, shouldLogContext: false)
            logger.error(#line, shouldLogContext: false)
            logger.critical(#line, shouldLogContext: false)
            logger.fault(#line, shouldLogContext: false)
        }
        #expect(methods == ["trace", "debug", "info", "notice", "warning", "error", "critical", "fault"])
    }

    @Test func explicitMetadataAndUnevaluatedMessage() {
        var calls = 0
        var evaluations = 0
        func message() -> Int { evaluations += 1; return evaluations }
        let logger: any Beaconable = ObservingBeacon { method, _, context, file, line, function in
            calls += 1
            #expect(method == "info")
            #expect(!context)
            #expect(file == "Injected.swift")
            #expect(line == 42)
            #expect(function == "load()")
        }

        logger.info(message(), file: "Injected.swift", line: 42, function: "load()", shouldLogContext: false)
        logger.info(message(), shouldLogContext: false, file: "Injected.swift", line: 42, function: "load()")
        #expect(calls == 2)
        #expect(evaluations == 0)
    }
}

private struct ObservingBeacon: Beaconable {
    let observe: (String, () -> Any, Bool, String, Int, String) -> Void

    func trace(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        observe("trace", message, shouldLogContext, file, line, function)
    }

    func debug(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        observe("debug", message, shouldLogContext, file, line, function)
    }

    func info(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        observe("info", message, shouldLogContext, file, line, function)
    }

    func notice(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        observe("notice", message, shouldLogContext, file, line, function)
    }

    func warning(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        observe("warning", message, shouldLogContext, file, line, function)
    }

    func error(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        observe("error", message, shouldLogContext, file, line, function)
    }

    func critical(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        observe("critical", message, shouldLogContext, file, line, function)
    }

    func fault(_ message: @autoclosure () -> Any, shouldLogContext: Bool, file: String, line: Int, function: String) {
        observe("fault", message, shouldLogContext, file, line, function)
    }
}
