//
//  SplitMix64.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 12/14/26.
//  Apache License 2.0
//

import Foundation

/// A seeded random number generator whose every output, and every draw built on it, is the same on
/// every device and in every release.
///
/// SplitMix64 is Steele, Lea and Vigna's 64-bit generator: a counter stepped by the golden-ratio
/// constant and scrambled by two xor-shift-multiply rounds. Equal seeds give equal sequences.
///
/// Use it wherever a sequence must repeat: a daily puzzle everyone shares, a replayed match, a
/// particle placed from its seed and its index, a test fixture. Draw through its own ``next(_:)``,
/// ``unit()``, ``gaussian()``, ``element(_:)`` and ``shuffled(_:)``, which are fixed. The standard
/// library's `random(in:using:)`, `randomElement(using:)` and `shuffled(using:)` also accept it, but
/// the arithmetic they apply to its output may change between Swift releases.
///
/// It is not a source of secure randomness. For anything that must not repeat, use
/// `SystemRandomNumberGenerator`.
///
/// ## Example
///
/// ```swift
/// var random = SplitMix64(20_261_214)
/// let puzzle = random.element(puzzles)
/// let order = random.shuffled(tiles)
/// let roll = random.next(6) + 1
/// ```
public struct SplitMix64: RandomNumberGenerator, Hashable, Sendable, Codable {

    /// The golden-ratio constant the counter steps by.
    private static let increment: UInt64 = 0x9E37_79B9_7F4A_7C15

    /// The generator's whole state, so saving it saves exactly where the sequence is.
    public private(set) var state: UInt64

    /// Creates a generator whose sequence is fixed by its seed.
    ///
    /// ## Example
    ///
    /// ```swift
    /// var random = SplitMix64(42)
    /// let value = random.next()
    /// ```
    ///
    /// - Parameter seed: Any value. Equal seeds give equal sequences.
    public init(_ seed: UInt64) {
        state = seed
    }

    /// Creates the generator for one item of many drawn from one seed, such as one particle.
    ///
    /// Neighboring items and different seeds start far apart, so each item's sequence is its own.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let offsets = (0..<count).map { index in
    ///     var random = SplitMix64(seed, stream: index)
    ///     return random.unit()
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - seed: The seed every item shares.
    ///   - stream: The item's place, which gives it a sequence of its own.
    public init(_ seed: UInt64, stream: Int) {
        state = seed ^ (UInt64(bitPattern: Int64(stream)) &* Self.increment)
    }

    /// Creates a generator from a single encoded state, so a saved generator is one number.
    ///
    /// - Parameter decoder: The decoder to read from.
    ///
    /// - Throws: An error when the value is not a `UInt64`.
    public init(from decoder: any Decoder) throws {
        state = try decoder.singleValueContainer().decode(UInt64.self)
    }

    /// Encodes the generator as its state alone.
    ///
    /// - Parameter encoder: The encoder to write to.
    ///
    /// - Throws: An error when the encoder can't write the value.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(state)
    }

    /// Mixes a value into a well-distributed one, with no state: SplitMix64's finalizer.
    ///
    /// Use it to derive a seed from another, such as a day's number.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let seed = SplitMix64.mix(UInt64(dayNumber))
    /// ```
    ///
    /// - Parameter value: The value to mix.
    ///
    /// - Returns: The mixed value.
    public static func mix(_ value: UInt64) -> UInt64 {
        var mixed = value
        mixed = (mixed ^ (mixed >> 30)) &* 0xBF58_476D_1CE4_E5B9
        mixed = (mixed ^ (mixed >> 27)) &* 0x94D0_49BB_1331_11EB
        return mixed ^ (mixed >> 31)
    }

    public mutating func next() -> UInt64 {
        state &+= Self.increment
        return Self.mix(state)
    }

    /// A whole number from zero up to, and never reaching, a bound, each equally likely.
    ///
    /// Draws past the largest multiple of the bound are drawn again, so no result is favored.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let die = random.next(6) + 1
    /// ```
    ///
    /// - Parameter upperBound: The number of possible results, above zero.
    ///
    /// - Returns: A number in `0..<upperBound`.
    ///
    /// - Precondition: `upperBound` is above zero.
    public mutating func next(_ upperBound: Int) -> Int {
        precondition(upperBound > 0, "A draw needs a bound above zero.")
        let bound = UInt64(upperBound)
        let limit = UInt64.max - UInt64.max % bound
        var value = next()
        while value >= limit {
            value = next()
        }
        return Int(value % bound)
    }

    /// A number from zero up to, and never reaching, one, from the top 53 bits of the next value.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let opacity = 0.4 + random.unit() * 0.6
    /// ```
    ///
    /// - Returns: A number in `0..<1`.
    public mutating func unit() -> Double {
        Double(next() >> 11) * 0x1.0p-53
    }

    /// A number from the standard normal distribution, with mean 0 and deviation 1.
    ///
    /// It takes two ``unit()`` draws through the Box–Muller transform and keeps one result, so the
    /// generator's state stays the whole story.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let jitter = random.gaussian() * 0.05
    /// ```
    ///
    /// - Returns: A normally distributed number.
    public mutating func gaussian() -> Double {
        let first = 1 - unit()
        let second = unit()
        return (-2 * log(first)).squareRoot() * cos(2 * .pi * second)
    }

    /// One element of a collection, each equally likely.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let greeting = random.element(["Hello", "Hi", "Hey"])
    /// ```
    ///
    /// - Parameter elements: The collection to draw from.
    ///
    /// - Returns: The element drawn, or `nil` when the collection is empty.
    public mutating func element<Element>(_ elements: some RandomAccessCollection<Element>) -> Element? {
        guard !elements.isEmpty else { return nil }
        let offset = next(elements.count)
        return elements[elements.index(elements.startIndex, offsetBy: offset)]
    }

    /// The elements in an order that depends only on the generator's state, by a Fisher–Yates
    /// shuffle from the last element down.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let deck = random.shuffled(cards)
    /// ```
    ///
    /// - Parameter elements: The elements to shuffle.
    ///
    /// - Returns: The shuffled elements.
    public mutating func shuffled<Element>(_ elements: some Sequence<Element>) -> [Element] {
        var shuffled = Array(elements)
        guard shuffled.count > 1 else { return shuffled }
        for index in stride(from: shuffled.count - 1, to: 0, by: -1) {
            shuffled.swapAt(index, next(index + 1))
        }
        return shuffled
    }
}
