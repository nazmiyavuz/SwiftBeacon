//
//  ContentView.swift
//  SwiftBeaconExample
//

import SwiftBeacon
import SwiftUI

struct ContentView: View {
    private var applicationBuildConfiguration: String {
        #if DEBUG
        "Debug"
        #else
        "Release"
        #endif
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("SwiftBeacon")
                .font(.largeTitle.bold())

            Text("Logging Example")
                .font(.title3)
                .foregroundStyle(.secondary)

            Text("Application build: \(applicationBuildConfiguration)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button("Log Message") {
                SwiftBeacon.shared.info("Hello from SwiftBeacon!")
            }
            .buttonStyle(.borderedProminent)

            Text("Open the Xcode console or Console.app to observe unified logging output from this application.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
