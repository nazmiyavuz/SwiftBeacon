//
//  SwiftBeaconExampleApp.swift
//  SwiftBeaconExample
//

import SwiftUI

@main
struct SwiftBeaconExampleApp: App {
    init() {
        APISmokeChecks.run()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
