//
//  InstallSourceTests.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 12/14/26.
//  Apache License 2.0
//

import StoreKit
import Testing
@testable import SwiftyLoadLetter

/// Tests for the `InstallSource` enum: how a transaction's environment maps onto it, and the
/// text and symbols it shows.
@Suite("InstallSource") struct InstallSourceTests {

    @Test("Each StoreKit environment maps to its source")
    func environments() {
        #expect(InstallSource(.production) == .appStore)
        #expect(InstallSource(.sandbox) == .testFlight)
        #expect(InstallSource(.xcode) == .xcode)
    }

    @Test("An environment StoreKit adds later is unverified")
    func unknownEnvironment() {
        #expect(InstallSource(AppStore.Environment(rawValue: "Unknown")) == .unverified)
    }

    @Test("Raw value round-trips", arguments: InstallSource.allCases)
    func rawValueRoundTrips(source: InstallSource) {
        #expect(InstallSource(rawValue: source.rawValue) == source)
    }

    @Test("Every source has a name, an icon and details", arguments: InstallSource.allCases)
    func displayText(source: InstallSource) {
        #expect(!source.name.isEmpty)
        #expect(!source.icon.isEmpty)
        #expect(!source.details.isEmpty)
    }

    @Test("No two sources share a name or an icon")
    func distinct() {
        #expect(Set(InstallSource.allCases.map(\.name)).count == InstallSource.allCases.count)
        #expect(Set(InstallSource.allCases.map(\.icon)).count == InstallSource.allCases.count)
    }
}
