import Testing
@testable import SwiftBeacon

struct ContextTests {
    @Test func descriptionUsesLastPathComponent() {
        let context = Context(file: "/project/Sources/Feed/Feed.swift", function: "load(page:)", line: 42)
        #expect(context.description == "Feed.swift:42 load(page:)")
    }

    @Test func descriptionKeepsBareFilename() {
        let context = Context(file: "Cache.swift", function: "reset()", line: 107)
        #expect(context.description == "Cache.swift:107 reset()")
    }
}
