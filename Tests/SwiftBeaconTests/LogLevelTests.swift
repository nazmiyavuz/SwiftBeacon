import Testing
@testable import SwiftBeacon

struct LogLevelTests {
    @Test func severityPrefixes() {
        #expect(LogLevel.trace.prefix == "LOGGER.TRACE 🟣")
        #expect(LogLevel.debug.prefix == "LOGGER.DEBUG 🔵")
        #expect(LogLevel.info.prefix == "LOGGER.INFO 🟢")
        #expect(LogLevel.notice.prefix == "LOGGER.NOTICE ⚪️")
        #expect(LogLevel.warning.prefix == "LOGGER.WARNING 🟠")
        #expect(LogLevel.error.prefix == "LOGGER.ERROR 🔴")
        #expect(LogLevel.critical.prefix == "LOGGER.CRITICAL ❗️🧨 ♥️")
        #expect(LogLevel.fault.prefix == "LOGGER.FAULT ‼️💥💔")
    }
}
