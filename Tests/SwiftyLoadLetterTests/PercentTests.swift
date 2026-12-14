import Foundation
import Testing
@testable import SwiftyLoadLetter

/// Tests that a percentage on the 0–100 scale keeps up to two fraction digits, in a fixed locale so
/// the separators don't follow the machine running the tests.
@Suite("Percent") struct PercentTests {

    private static let locale = Locale(identifier: "en_US")

    @Test("A Double keeps up to two fraction digits", arguments: [
        (30.0, "30%"), (43.75, "43.75%"), (0.5, "0.5%"), (33.333, "33.33%"),
    ])
    func doublePercent(_ value: Double, _ expected: String) {
        #expect(value.percent(Self.locale) == expected)
    }

    @Test("An Int reads as the same whole Double does")
    func intMatchesDouble() {
        #expect(5.percent == 5.0.percent)
        #expect(35.percent == 35.0.percent)
    }

    @Test("percent and asPercent agree on the same share, on their own scales")
    func scalesAgree() {
        #expect(30.0.percent == 0.3.asPercent())
    }
}
