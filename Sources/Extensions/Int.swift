//
//  Int.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 12/14/26.
//  Apache License 2.0
//

public extension Int {

    /// The integer as a `Double`: `5` becomes `5.0`.
    var asDouble: Double {
        Double(self)
    }

    /// Whether the integer is `0`.
    var isZero: Bool {
        self == 0
    }

    /// Whether the integer is greater than zero, or at least zero when `includeZero` is `true`.
    ///
    /// ## Example
    /// ```swift
    /// 1.isPositive()       // true
    /// (-3).isPositive()    // false
    /// 0.isPositive()       // false
    /// 0.isPositive(true)   // true
    /// ```
    ///
    /// - Parameter includeZero: Whether zero counts as positive. Defaults to `false`.
    ///
    /// - Returns: `true` when the integer is positive.
    func isPositive(_ includeZero: Bool = false) -> Bool {
        includeZero ? self >= 0 : self > 0
    }

    /// The integer, already on a 0–100 scale, formatted as a percentage: `5` becomes `"5%"`.
    ///
    /// It reads exactly as `Double.percent` does for the same whole number. For a fraction on a 0–1
    /// scale, use `Double.asPercent(_:)`.
    ///
    /// ## Example
    /// ```swift
    /// 35.percent   // "35%"
    /// ```
    ///
    /// - Returns: The integer followed by a percent sign.
    var percent: String {
        asDouble.percent
    }
}
