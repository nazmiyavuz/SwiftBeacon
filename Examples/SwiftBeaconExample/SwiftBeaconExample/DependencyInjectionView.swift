//
//  DependencyInjectionView.swift
//  SwiftBeaconExample
//

import SwiftBeacon
import SwiftUI
import UIKit

private enum InjectionLoggerKind: String, CaseIterable, Identifiable {
    case shared = "Shared"
    case named = "Named"
    case mock = "Mock"

    var id: String { rawValue }
}

struct DependencyInjectionView: View {
    @State private var loggerKind: InjectionLoggerKind = .shared
    @State private var namedLogger = SwiftBeacon(logName: "Service")
    @State private var mockLogger = RecordingBeacon()
    @State private var operationCount = 0
    @State private var mockRecords: [RecordingBeacon.Record] = []
    @State private var didCopyCode = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                headerCard
                explanationCard
                loggerSelectionCard
                actionsCard
                resultsCard
                codePreviewCard
            }
            .padding()
            .frame(maxWidth: 720)
            .frame(maxWidth: .infinity)
        }
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }

    private var headerCard: some View {
        demoCard {
            VStack(alignment: .leading, spacing: 4) {
                HStack(alignment: .top, spacing: 12) {
                    Label("Dependency Injection", systemImage: "arrow.triangle.branch")
                        .font(.title2.bold())
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    ExampleEnvironmentBadge()
                }
                .accessibilityAddTraits(.isHeader)

                Text(ExampleAppEnvironment.summary)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var explanationCard: some View {
        demoCard {
            VStack(alignment: .leading, spacing: 8) {
                Text("ExampleService depends on `any Beaconable`, not on a concrete SwiftBeacon type. Inject shared, named, or a mock conformer without changing the service.")
                    .font(.body)
                Text("Mock records are example-app captures only. They are not Apple unified logging output. The mock evaluates messages when it records them; SwiftBeacon’s Debug-only contract does not apply to the mock.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var loggerSelectionCard: some View {
        demoCard {
            VStack(alignment: .leading, spacing: 12) {
                Label("Injected Logger", systemImage: "gearshape.2.fill")
                    .font(.headline)

                Picker("Injected Logger", selection: $loggerKind) {
                    ForEach(InjectionLoggerKind.allCases) { kind in
                        Text(kind.rawValue).tag(kind)
                    }
                }
                .pickerStyle(.segmented)
                .accessibilityLabel("Injected logger")

                switch loggerKind {
                case .shared:
                    Text("Uses SwiftBeacon.shared.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                case .named:
                    Text("Uses a reused SwiftBeacon(logName: \"Service\") instance.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                case .mock:
                    Text("Uses RecordingBeacon, an example-only Beaconable mock.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private var actionsCard: some View {
        demoCard {
            VStack(alignment: .leading, spacing: 12) {
                Button("Perform Operation") {
                    performOperation()
                }
                .buttonStyle(.borderedProminent)
                .frame(minHeight: 44)
                .accessibilityLabel("Perform operation")

                Button("Reset") {
                    resetDemonstration()
                }
                .buttonStyle(.bordered)
                .frame(minHeight: 44)
                .disabled(operationCount == 0 && mockRecords.isEmpty)
                .accessibilityLabel("Reset injection demonstration")
            }
        }
    }

    private var resultsCard: some View {
        demoCard {
            VStack(alignment: .leading, spacing: 8) {
                Label("Results", systemImage: "list.bullet.rectangle")
                    .font(.headline)
                labeledRow("Operations performed", value: "\(operationCount)")

                if loggerKind == .mock {
                    labeledRow("Mock invocations", value: "\(mockRecords.count)")
                    Text("Mock logger records")
                        .font(.subheadline.weight(.semibold))
                        .padding(.top, 4)
                    if mockRecords.isEmpty {
                        Text("No mock records yet.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(mockRecords) { record in
                            Text("\(record.method): \(record.message)")
                                .font(.system(.footnote, design: .monospaced))
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        Text("These lines are mock captures inside the example app, not Console.app / unified logging output.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                } else {
                    Text("Shared and Named loggers emit through SwiftBeacon. Observe the Xcode console or Console.app when the library target is compiled with DEBUG.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private var codePreviewCard: some View {
        demoCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Label("Swift Example", systemImage: "chevron.left.forwardslash.chevron.right")
                        .font(.headline)
                    Spacer(minLength: 8)
                    Button(didCopyCode ? "Copied" : "Copy Code") {
                        UIPasteboard.general.string = swiftExampleCode
                        didCopyCode = true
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
            }
        }
    }

    private func performOperation() {
        let service = ExampleService(logger: selectedLogger)
        service.performOperation()
        operationCount += 1
        mockRecords = mockLogger.records
        didCopyCode = false
    }

    private var selectedLogger: any Beaconable {
        switch loggerKind {
        case .shared:
            return SwiftBeacon.shared
        case .named:
            return namedLogger
        case .mock:
            return mockLogger
        }
    }

    private func resetDemonstration() {
        operationCount = 0
        mockLogger.reset()
        mockRecords = []
        didCopyCode = false
    }

    private var swiftExampleCode: String {
        switch loggerKind {
        case .shared:
            return """
            import SwiftBeacon

            struct ExampleService {
                let logger: any Beaconable

                func performOperation() {
                    logger.info("Operation started")
                    logger.debug("Processing data")
                    logger.info("Operation completed")
                }
            }

            let service = ExampleService(logger: SwiftBeacon.shared)
            service.performOperation()
            """
        case .named:
            return """
            import SwiftBeacon

            struct ExampleService {
                let logger: any Beaconable

                func performOperation() {
                    logger.info("Operation started")
                    logger.debug("Processing data")
                    logger.info("Operation completed")
                }
            }

            let logger = SwiftBeacon(logName: "Service")
            let service = ExampleService(logger: logger)
            service.performOperation()
            """
        case .mock:
            return """
            import SwiftBeacon

            struct ExampleService {
                let logger: any Beaconable

                func performOperation() {
                    logger.info("Operation started")
                    logger.debug("Processing data")
                    logger.info("Operation completed")
                }
            }

            // Example-only mock; not unified logging.
            let mock = RecordingBeacon()
            let service = ExampleService(logger: mock)
            service.performOperation()
            """
        }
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

    private func demoCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(12)
    }
}

struct DependencyInjectionView_Previews: PreviewProvider {
    static var previews: some View {
        DependencyInjectionView()
    }
}
