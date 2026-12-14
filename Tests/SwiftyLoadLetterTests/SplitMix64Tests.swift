import Foundation
import Testing
@testable import SwiftyLoadLetter

/// Pins `SplitMix64`'s outputs, so no change to its arithmetic can alter a sequence that was
/// already drawn, saved or shared.
@Suite("SplitMix64") struct SplitMix64Tests {

    @Test("Seed 0 gives the published SplitMix64 reference outputs")
    func referenceOutputs() {
        var random = SplitMix64(0)
        #expect(random.next() == 0xE220_A839_7B1D_CDAF)
        #expect(random.next() == 0x6E78_9E6A_A1B9_65F4)
        #expect(random.next() == 0x06C4_5D18_8009_454F)
    }

    @Test("Equal seeds give equal sequences, and different seeds different ones")
    func seeds() {
        var first = SplitMix64(20_261_214)
        var second = SplitMix64(20_261_214)
        var other = SplitMix64(20_261_215)
        let firstValues = (0..<3).map { _ in first.next() }
        let secondValues = (0..<3).map { _ in second.next() }
        let otherValues = (0..<3).map { _ in other.next() }
        #expect(firstValues == [0x208A_E84C_3367_C675, 0x2B8D_2106_6B99_9B94, 0xC895_4976_9A23_888C])
        #expect(firstValues == secondValues)
        #expect(firstValues != otherValues)
    }

    @Test("mix is SplitMix64's finalizer")
    func mix() {
        #expect(SplitMix64.mix(0) == 0)
        #expect(SplitMix64.mix(1) == 0x5692_161D_100B_05E5)
    }

    @Test("next(_:) draws pinned values in range")
    func bounded() {
        var random = SplitMix64(42)
        #expect((0..<8).map { _ in random.next(10) } == [3, 1, 8, 4, 0, 2, 5, 8])
    }

    @Test("unit() takes the top 53 bits of the next value")
    func unit() {
        var random = SplitMix64(42)
        #expect(random.unit() == 0.7415648787718233)
        #expect(random.unit() == 0.1599103928769201)
        #expect(random.unit() == 0.27860113025513866)
    }

    @Test("gaussian() draws pinned values through Box–Muller")
    func gaussian() {
        var random = SplitMix64(42)
        #expect(abs(random.gaussian() - 0.8822489062222688) < 1e-12)
        #expect(abs(random.gaussian() - -0.4508498757188601) < 1e-12)
    }

    @Test("element(_:) draws pinned elements, and nil from an empty collection")
    func element() {
        var random = SplitMix64(42)
        let letters = Array("abcde")
        #expect((0..<5).compactMap { _ in random.element(letters) } == Array("dbdea"))
        #expect(random.element([Int]()) == nil)
    }

    @Test("shuffled(_:) gives a pinned order of the same elements")
    func shuffled() {
        var random = SplitMix64(42)
        #expect(random.shuffled(1...9) == [8, 5, 9, 3, 6, 7, 1, 4, 2])
        #expect(random.shuffled([7]) == [7])
        #expect(random.shuffled([Int]()) == [])
    }

    @Test("A stream starts from the seed mixed with its place")
    func streams() {
        #expect(SplitMix64(7, stream: 0).state == 7)
        #expect(SplitMix64(7, stream: 3).state == 0xDAA6_6D2C_7DDF_7438)
        #expect(SplitMix64(7, stream: -1).state == 0x61C8_8646_80B5_83EC)
        var random = SplitMix64(7, stream: 3)
        #expect(random.next() == 0x28CE_B6E1_EDDA_D0C2)
    }

    @Test("A generator encodes as its state alone and decodes where it left off")
    func codable() throws {
        var random = SplitMix64(42)
        _ = random.next()
        let data = try JSONEncoder().encode(random)
        #expect(String(decoding: data, as: UTF8.self) == "\(random.state)")
        var restored = try JSONDecoder().decode(SplitMix64.self, from: data)
        #expect(restored == random)
        let resumed = restored.next()
        #expect(resumed == random.next())
    }
}
