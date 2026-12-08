import SwiftBeacon
import Testing

struct SwiftBeaconTests {
    enum Method: CaseIterable {
        case trace, debug, info, notice, warning, error, critical, fault
    }

    private struct CountedMessage: CustomStringConvertible {
        let onDescribe: () -> Void

        var description: String {
            onDescribe()
            return "test message"
        }
    }

    @Test func swiftBeaconIsSendable() {
        func requireSendable<T: Sendable>(_: T) {}
        requireSendable(SwiftBeacon())
        requireSendable(SwiftBeacon.shared)
    }

    @Test(arguments: Method.allCases, [true, false])
    func messageEvaluationAndFormatting(method: Method, shouldLogContext: Bool) {
        let logger = SwiftBeacon()
        expectMessageEvaluation { message in
            switch method {
            case .trace:    logger.trace(message(), shouldLogContext: shouldLogContext)
            case .debug:    logger.debug(message(), shouldLogContext: shouldLogContext)
            case .info:     logger.info(message(), shouldLogContext: shouldLogContext)
            case .notice:   logger.notice(message(), shouldLogContext: shouldLogContext)
            case .warning:  logger.warning(message(), shouldLogContext: shouldLogContext)
            case .error:    logger.error(message(), shouldLogContext: shouldLogContext)
            case .critical: logger.critical(message(), shouldLogContext: shouldLogContext)
            case .fault:    logger.fault(message(), shouldLogContext: shouldLogContext)
            }
        }
    }

    @Test(arguments: Method.allCases, [true, false])
    func protocolMessageEvaluationAndFormatting(method: Method, shouldLogContext: Bool) {
        let logger: any Beaconable = SwiftBeacon()
        expectMessageEvaluation { message in
            switch method {
            case .trace:    logger.trace(message(), shouldLogContext: shouldLogContext)
            case .debug:    logger.debug(message(), shouldLogContext: shouldLogContext)
            case .info:     logger.info(message(), shouldLogContext: shouldLogContext)
            case .notice:   logger.notice(message(), shouldLogContext: shouldLogContext)
            case .warning:  logger.warning(message(), shouldLogContext: shouldLogContext)
            case .error:    logger.error(message(), shouldLogContext: shouldLogContext)
            case .critical: logger.critical(message(), shouldLogContext: shouldLogContext)
            case .fault:    logger.fault(message(), shouldLogContext: shouldLogContext)
            }
        }
    }

    @Test(arguments: Method.allCases, [true, false])
    func sharedMessageEvaluationAndFormatting(method: Method, shouldLogContext: Bool) {
        expectMessageEvaluation { message in
            switch method {
            case .trace:    SwiftBeacon.shared.trace(message(), shouldLogContext: shouldLogContext)
            case .debug:    SwiftBeacon.shared.debug(message(), shouldLogContext: shouldLogContext)
            case .info:     SwiftBeacon.shared.info(message(), shouldLogContext: shouldLogContext)
            case .notice:   SwiftBeacon.shared.notice(message(), shouldLogContext: shouldLogContext)
            case .warning:  SwiftBeacon.shared.warning(message(), shouldLogContext: shouldLogContext)
            case .error:    SwiftBeacon.shared.error(message(), shouldLogContext: shouldLogContext)
            case .critical: SwiftBeacon.shared.critical(message(), shouldLogContext: shouldLogContext)
            case .fault:    SwiftBeacon.shared.fault(message(), shouldLogContext: shouldLogContext)
            }
        }
    }

    @Test func unboundInstanceMethodReferenceRemainsValid() {
        let makeInfo = SwiftBeacon.info(
            _:shouldLogContext:file:line:function:
        )
        let writeInfo = makeInfo(SwiftBeacon())
        writeInfo("Message", true, #file, #line, #function)

        let writeShared = makeInfo(SwiftBeacon.shared)
        writeShared("Shared message", true, #file, #line, #function)
    }

    @Test func typedInitializerReferenceRemainsValid() {
        let factory: () -> SwiftBeacon = SwiftBeacon.init
        let logger = factory()
        logger.info("Initialized via typed reference")
        #expect(type(of: logger) == SwiftBeacon.self)
    }

    @Test func sharedSupportsDependencyInjection() {
        func useLogger(_ logger: any Beaconable) {
            logger.info("injected")
        }
        func useGeneric<T: Beaconable>(_ logger: T) {
            logger.debug("generic")
        }

        useLogger(SwiftBeacon.shared)
        useGeneric(SwiftBeacon.shared)
    }

    @Test func sharedConcurrentAccess() async {
        await withTaskGroup(of: Void.self) { group in
            for index in 0..<8 {
                group.addTask {
                    SwiftBeacon.shared.info("task-\(index)")
                }
            }
        }

        await Task.detached {
            SwiftBeacon.shared.debug("detached")
        }.value

        await MainActor.run {
            SwiftBeacon.shared.notice("main-actor")
        }

        actor SharedCaller {
            func log() {
                SwiftBeacon.shared.warning("actor")
            }
        }
        await SharedCaller().log()
    }

    private func expectMessageEvaluation(_ log: (() -> CountedMessage) -> Void) {
        var evaluations = 0
        var descriptions = 0
        func message() -> CountedMessage {
            evaluations += 1
            return CountedMessage { descriptions += 1 }
        }

        log(message)

        #if DEBUG
        let expected = 1
        #else
        let expected = 0
        #endif
        #expect(evaluations == expected)
        #expect(descriptions == expected)
    }
}
