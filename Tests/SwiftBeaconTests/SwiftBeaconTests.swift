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
