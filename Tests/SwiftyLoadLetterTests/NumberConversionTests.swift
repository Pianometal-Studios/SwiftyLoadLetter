import Testing
@testable import SwiftyLoadLetter

/// Tests for the conversions between `Int` and `Double`, their ranges, and the sign checks.
@Suite("Number conversions") struct NumberConversionTests {

    @Test("A Double rounds to the nearest Int, or truncates toward zero")
    func doubleAsInt() {
        #expect(3.7.asInt() == 4)
        #expect(3.7.asInt(false) == 3)
        #expect((-3.7).asInt() == -4)
        #expect((-3.7).asInt(false) == -3)
        #expect(2.5.asInt() == 3)
    }

    @Test("An Int widens to a Double")
    func intAsDouble() {
        #expect(5.asDouble == 5.0)
        #expect((-2).asDouble == -2.0)
    }

    @Test("isZero is true only for zero")
    func isZero() {
        #expect(0.isZero)
        #expect(!1.isZero)
        #expect(!(-1).isZero)
    }

    @Test("isPositive leaves zero out unless asked to include it")
    func isPositive() {
        #expect(1.isPositive())
        #expect(!(-3).isPositive())
        #expect(!0.isPositive())
        #expect(0.isPositive(true))
        #expect(!(-1).isPositive(true))
    }

    @Test("An integer range widens to a double range")
    func intRangeToDouble() {
        #expect((0...10).asDouble == 0.0...10.0)
        #expect((-5...5).asDouble == -5.0...5.0)
    }

    @Test("A double range narrows to an integer range, rounded")
    func doubleRangeToInt() {
        #expect((0.0...10.0).asInt == 0...10)
        #expect((0.4...9.6).asInt == 0...10)
        #expect((1.5...2.5).asInt == 2...3)
    }

    @Test("A round trip through both range conversions keeps the bounds")
    func rangeRoundTrip() {
        let original = 3...17
        #expect(original.asDouble.asInt == original)
    }
}
