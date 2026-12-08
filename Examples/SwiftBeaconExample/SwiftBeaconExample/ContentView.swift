//
//  ContentView.swift
//  SwiftBeaconExample
//

import SwiftBeacon
import SwiftUI
import UIKit

struct ContentView: View {
    @State private var loggerMode: LoggerMode = .shared
    @State private var namedCategoryInput = "Network"
    @State private var appliedNamedCategory = "Network"
    @State private var defaultLogger = SwiftBeacon()
    @State private var namedLogger = SwiftBeacon(logName: "Network")
    @State private var message = "Hello from SwiftBeacon!"
    @State private var includeSourceContext = true
    @State private var selectedSeverity: PlaygroundSeverity = .info
    @State private var lastAttempt: LoggingAttempt?
    @State private var attemptedLoggingCalls = 0
    @State private var categoryValidationMessage: String?
    @State private var didCopyCode = false
    @ScaledMetric(relativeTo: .body) private var messageEditorMinHeight: CGFloat = 88

    private var applicationBuildConfiguration: String {
        #if DEBUG
        "Debug"
        #else
        "Release"
        #endif
    }

    private var activeLogger: any Beaconable {
        switch loggerMode {
        case .shared:
            return SwiftBeacon.shared
        case .standard:
            return defaultLogger
        case .named:
            return namedLogger
        }
    }

    private var trimmedNamedCategory: String {
        namedCategoryInput.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var canUseNamedLogger: Bool {
        !trimmedNamedCategory.isEmpty
    }

    private var loggingEnabled: Bool {
        loggerMode != .named || canUseNamedLogger
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                headerSection
                buildConfigurationSection
                loggerConfigurationSection
                messageConfigurationSection
                severitySection
                codePreviewSection
                loggingAttemptSection
                consoleInstructionsSection
            }
            .padding()
            .frame(maxWidth: 720)
            .frame(maxWidth: .infinity)
        }
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }

    // MARK: - Sections

    private var headerSection: some View {
        playgroundCard {
            HStack(alignment: .top, spacing: 16) {
                Image(systemName: "light.beacon.max.fill")
                    .font(.system(size: 36))
                    .foregroundStyle(.tint)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 4) {
                    Text("SwiftBeacon")
                        .font(.largeTitle.bold())
                    Text("Logging Playground")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 0)
            }
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.isHeader)
        }
    }

    private var buildConfigurationSection: some View {
        playgroundCard {
            VStack(alignment: .leading, spacing: 8) {
                sectionTitle("Application Build", systemImage: "hammer.fill")
                Text(applicationBuildConfiguration)
                    .font(.title3.weight(.semibold))
                Text("This label reflects the example app target's DEBUG compilation condition. It does not independently verify how the SwiftBeacon package target was compiled.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var loggerConfigurationSection: some View {
        playgroundCard {
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle("Logger", systemImage: "gearshape.2.fill")

                Picker("Logger", selection: $loggerMode) {
                    ForEach(LoggerMode.allCases) { mode in
                        Text(mode.rawValue).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                .accessibilityLabel("Logger mode")

                switch loggerMode {
                case .shared:
                    Text("Uses SwiftBeacon.shared, the immutable default logger with the SwiftBeacon category.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                case .standard:
                    Text("Uses a reused SwiftBeacon() instance with the default SwiftBeacon category.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                case .named:
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Category")
                            .font(.subheadline.weight(.semibold))
                        TextField("Category name", text: $namedCategoryInput)
                            .textFieldStyle(.roundedBorder)
                            .autocapitalization(.none)
                            .disableAutocorrection(true)
                            .accessibilityLabel("Named logger category")

                        Button("Apply Category") {
                            _ = applyNamedCategory()
                        }
                        .buttonStyle(.bordered)
                        .disabled(!canUseNamedLogger)

                        if let categoryValidationMessage {
                            Text(categoryValidationMessage)
                                .font(.footnote)
                                .foregroundStyle(.red)
                        } else {
                            Text("Active category: \(appliedNamedCategory). Empty category names are blocked in this example and are not sent to SwiftBeacon. Shared and Default loggers are left unchanged.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }
    }

    private var messageConfigurationSection: some View {
        playgroundCard {
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle("Message", systemImage: "text.bubble.fill")

                Text("Message")
                    .font(.subheadline.weight(.semibold))
                TextEditor(text: $message)
                    .frame(minHeight: messageEditorMinHeight)
                    .padding(4)
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                    .accessibilityLabel("Log message")

                Toggle(isOn: $includeSourceContext) {
                    Text("Include source context")
                }
                .accessibilityHint("Passes shouldLogContext to SwiftBeacon.")
            }
        }
    }

    private var severitySection: some View {
        playgroundCard {
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle("Severity", systemImage: "slider.horizontal.3")
                Text("Each control calls the matching SwiftBeacon method on the selected logger.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 12),
                        GridItem(.flexible(), spacing: 12)
                    ],
                    spacing: 12
                ) {
                    ForEach(PlaygroundSeverity.allCases) { severity in
                        Button {
                            log(severity)
                        } label: {
                            Label(severity.rawValue, systemImage: severity.symbolName)
                                .frame(maxWidth: .infinity, minHeight: 44)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(severity.tintColor)
                        .disabled(!loggingEnabled)
                        .accessibilityLabel("\(severity.rawValue) severity")
                        .accessibilityHint("Logs with the \(severity.rawValue.lowercased()) method.")
                    }
                }
            }
        }
    }

    private var codePreviewSection: some View {
        playgroundCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    sectionTitle("Swift Example", systemImage: "chevron.left.forwardslash.chevron.right")
                    Spacer(minLength: 8)
                    Button(didCopyCode ? "Copied" : "Copy Code") {
                        copyCode()
                    }
                    .buttonStyle(.bordered)
                    .accessibilityLabel("Copy code")
                }

                Text(swiftExampleCode)
                    .font(.system(.footnote, design: .monospaced))
                    .textSelection(.enabled)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                    .accessibilityLabel("Swift code example")

                Text("The preview is equivalent consumer code. Actual playground calls originate at the severity button action and forward that call site's file, line, and function into SwiftBeacon.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var loggingAttemptSection: some View {
        playgroundCard {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    sectionTitle("Logging Activity", systemImage: "clock.fill")
                    Spacer(minLength: 8)
                    Button("Reset") {
                        resetLoggingActivity()
                    }
                    .buttonStyle(.bordered)
                    .disabled(attemptedLoggingCalls == 0 && lastAttempt == nil)
                    .accessibilityLabel("Reset logging activity")
                }

                labeledRow("Attempted logging calls", value: "\(attemptedLoggingCalls)")
                Text("Counts valid severity actions in Debug and Release. An attempt does not guarantee unified logging output.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                if let lastAttempt {
                    Divider().padding(.vertical, 4)
                    Text("Last Attempt")
                        .font(.subheadline.weight(.semibold))
                    labeledRow("Severity", value: lastAttempt.severity.rawValue)
                    labeledRow("Logger", value: lastAttempt.mode.rawValue)
                    labeledRow("Category", value: lastAttempt.categoryDescription)
                    labeledRow("Source context", value: lastAttempt.includeSourceContext ? "Enabled" : "Disabled")
                    labeledRow("Message", value: lastAttempt.message)
                        .textSelection(.enabled)
                    labeledRow("Time", value: Self.attemptFormatter.string(from: lastAttempt.timestamp))
                    Text("Whether output appears depends on the library target's DEBUG compilation condition and unified logging filters.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.top, 4)
                } else {
                    Text("No logging attempt yet. Choose a severity to send a message.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private var consoleInstructionsSection: some View {
        playgroundCard {
            VStack(alignment: .leading, spacing: 8) {
                sectionTitle("Observe Output", systemImage: "desktopcomputer")
                Text("Watch the Xcode debug console while running from Xcode, or use Console.app and filter by the process SwiftBeaconExample or the subsystem matching this app’s bundle identifier. Named loggers also use the category you apply above.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Text("Release application builds still call SwiftBeacon; the library remains silent when compiled without DEBUG, including no message evaluation or formatting.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    // MARK: - Actions

    @discardableResult
    private func applyNamedCategory() -> Bool {
        let trimmed = trimmedNamedCategory
        guard !trimmed.isEmpty else {
            categoryValidationMessage = "Enter a non-empty category before applying or logging."
            return false
        }

        if trimmed != appliedNamedCategory {
            appliedNamedCategory = trimmed
            namedLogger = SwiftBeacon(logName: trimmed)
        }
        namedCategoryInput = trimmed
        categoryValidationMessage = nil
        return true
    }

    private func log(_ severity: PlaygroundSeverity) {
        if loggerMode == .named {
            guard applyNamedCategory() else { return }
        }

        selectedSeverity = severity
        // Defaulted file/line/function on PlaygroundSeverity.log are evaluated at this button-action call site.
        severity.log(
            with: activeLogger,
            message: message,
            shouldLogContext: includeSourceContext
        )

        attemptedLoggingCalls += 1
        lastAttempt = LoggingAttempt(
            severity: severity,
            mode: loggerMode,
            categoryDescription: categoryDescription(for: loggerMode),
            includeSourceContext: includeSourceContext,
            message: message,
            timestamp: Date()
        )
        didCopyCode = false
    }

    private func resetLoggingActivity() {
        attemptedLoggingCalls = 0
        lastAttempt = nil
    }

    private func copyCode() {
        UIPasteboard.general.string = swiftExampleCode
        didCopyCode = true
    }

    private func categoryDescription(for mode: LoggerMode) -> String {
        switch mode {
        case .shared, .standard:
            return "SwiftBeacon"
        case .named:
            return appliedNamedCategory
        }
    }

    private var swiftExampleCode: String {
        let escapedMessage = SwiftSnippetEscaping.stringLiteral(message)
        let escapedCategory = SwiftSnippetEscaping.stringLiteral(appliedNamedCategory)
        let contextArgument = includeSourceContext ? "" : ", shouldLogContext: false"
        let method = selectedSeverity.rawValue.lowercased()

        switch loggerMode {
        case .shared:
            return """
            import SwiftBeacon

            SwiftBeacon.shared.\(method)("\(escapedMessage)"\(contextArgument))
            """
        case .standard:
            return """
            import SwiftBeacon

            let logger = SwiftBeacon()
            logger.\(method)("\(escapedMessage)"\(contextArgument))
            """
        case .named:
            return """
            import SwiftBeacon

            let logger = SwiftBeacon(logName: "\(escapedCategory)")
            logger.\(method)("\(escapedMessage)"\(contextArgument))
            """
        }
    }

    // MARK: - Shared UI

    private func sectionTitle(_ title: String, systemImage: String) -> some View {
        Label(title, systemImage: systemImage)
            .font(.headline)
    }

    private func labeledRow(_ title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.body)
        }
        .accessibilityElement(children: .combine)
    }

    private func playgroundCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(12)
    }

    private static let attemptFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .medium
        return formatter
    }()
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
