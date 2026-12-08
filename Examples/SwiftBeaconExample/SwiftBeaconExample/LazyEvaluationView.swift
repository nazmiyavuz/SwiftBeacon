//
//  LazyEvaluationView.swift
//  SwiftBeaconExample
//

import SwiftBeacon
import SwiftUI
import UIKit

struct LazyEvaluationView: View {
    @State private var attemptCount = 0
    @State private var evaluationCount = 0
    @State private var formattingCount = 0
    @State private var didCopyCode = false

    /// Reference counters mutated only when SwiftBeacon actually evaluates / formats.
    @State private var evaluationBox = CounterBox()
    @State private var formattingBox = CounterBox()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                headerCard
                explanationCard
                countersCard
                actionsCard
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
                    Label("Lazy Evaluation", systemImage: "function")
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
                Text("SwiftBeacon accepts the message as an `@autoclosure`. The expression is evaluated only when the library target is compiled with `DEBUG`. This screen passes a real message-producing value into `SwiftBeacon.shared.info` and counts what actually runs.")
                    .font(.body)
                Text("Run Beacon(Dev) for Debug counters and Beacon(Prod) for Release. Custom `Beaconable` conformers define their own evaluation rules.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var countersCard: some View {
        demoCard {
            VStack(alignment: .leading, spacing: 8) {
                Label("Counters", systemImage: "number")
                    .font(.headline)
                labeledRow("Logging attempts", value: "\(attemptCount)")
                labeledRow("Message evaluations", value: "\(evaluationCount)")
                labeledRow("Custom description evaluations", value: "\(formattingCount)")
                Text("Attempts always increase when you tap Execute. Message and description counters increase only when SwiftBeacon evaluates and formats the autoclosure payload.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var actionsCard: some View {
        demoCard {
            VStack(alignment: .leading, spacing: 12) {
                Button("Execute Logging Call") {
                    executeLoggingCall()
                }
                .buttonStyle(.borderedProminent)
                .frame(minHeight: 44)
                .accessibilityLabel("Execute logging call")

                Button("Reset") {
                    resetCounters()
                }
                .buttonStyle(.bordered)
                .frame(minHeight: 44)
                .disabled(attemptCount == 0 && evaluationCount == 0 && formattingCount == 0)
                .accessibilityLabel("Reset evaluation counters")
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

    private func executeLoggingCall() {
        attemptCount += 1
        didCopyCode = false
        // Autoclosure defers `generateMessage()` until SwiftBeacon evaluates the message.
        SwiftBeacon.shared.info(generateMessage())
        evaluationCount = evaluationBox.value
        formattingCount = formattingBox.value
    }

    private func generateMessage() -> CountedDiagnostic {
        evaluationBox.value += 1
        return CountedDiagnostic(formattingBox: formattingBox)
    }

    private func resetCounters() {
        attemptCount = 0
        evaluationCount = 0
        formattingCount = 0
        evaluationBox = CounterBox()
        formattingBox = CounterBox()
        didCopyCode = false
    }

    private var swiftExampleCode: String {
        """
        import SwiftBeacon

        var evaluationCount = 0

        func generateMessage() -> String {
            evaluationCount += 1
            return "Diagnostic report"
        }

        // Autoclosure: generateMessage() runs only if SwiftBeacon evaluates the message.
        SwiftBeacon.shared.info(generateMessage())
        """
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

/// Reference box so counters can update when SwiftBeacon evaluates a payload.
final class CounterBox {
    var value = 0
}

/// Increments `formattingBox` only when SwiftBeacon stringifies the message (Debug path).
struct CountedDiagnostic: CustomStringConvertible {
    let formattingBox: CounterBox

    var description: String {
        formattingBox.value += 1
        return "Diagnostic report"
    }
}

struct LazyEvaluationView_Previews: PreviewProvider {
    static var previews: some View {
        LazyEvaluationView()
    }
}
