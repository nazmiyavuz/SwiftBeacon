//
//  APISmokeChecks.swift
//  SwiftBeaconExample
//
//  Compile-time and launch-time smoke checks for the public SwiftBeacon API.
//  Not part of the visible logging playground UI.
//

import SwiftBeacon

enum APISmokeChecks {
    static func run() {
        let shared = SwiftBeacon.shared
        let standard = SwiftBeacon()
        let network = SwiftBeacon(logName: "Network")
        let injected: any Beaconable = SwiftBeacon.shared

        shared.trace("API smoke: shared.trace")
        standard.debug("API smoke: standard.debug")
        network.info("API smoke: network.info")
        injected.notice("API smoke: injected.notice")
        shared.warning("API smoke: shared.warning")
        standard.error("API smoke: standard.error")
        network.critical("API smoke: network.critical")
        injected.fault("API smoke: injected.fault")
    }
}
