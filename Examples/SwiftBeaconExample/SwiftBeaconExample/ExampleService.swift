//
//  ExampleService.swift
//  SwiftBeaconExample
//
//  Example-only service that depends on Beaconable for logging.
//

import SwiftBeacon

struct ExampleService {
    let logger: any Beaconable

    func performOperation() {
        logger.info("Operation started")
        logger.debug("Processing data")
        logger.info("Operation completed")
    }
}
