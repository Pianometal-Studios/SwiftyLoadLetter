//
//  ClosedRange.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 12/14/26.
//  Apache License 2.0
//

public extension ClosedRange<Int> {

    /// The range with both bounds converted to `Double`.
    ///
    /// ## Example
    /// ```swift
    /// let domain = (1...10).asDouble   // 1.0...10.0
    /// ```
    ///
    /// - Returns: A `ClosedRange<Double>` with the original range's bounds.
    var asDouble: ClosedRange<Double> {
        lowerBound.asDouble...upperBound.asDouble
    }
}

public extension ClosedRange<Double> {

    /// The range with both bounds rounded to the nearest whole number.
    ///
    /// The inverse of `ClosedRange<Int>.asDouble`, and named for what it returns.
    ///
    /// ## Example
    /// ```swift
    /// let ticks = (0.4...9.6).asInt   // 0...10
    /// ```
    ///
    /// - Returns: A `ClosedRange<Int>` with the original range's bounds, rounded.
    ///
    /// - Precondition: Both bounds are finite and within `Int`'s range, or the conversion traps.
    var asInt: ClosedRange<Int> {
        lowerBound.asInt()...upperBound.asInt()
    }
}
