//
//  Double.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 1/8/26.
//  Apache License 2.0
//

import Foundation
import os

public extension Double {
    
    /// Returns the double value formatted as a localized percentage string.
    ///
    /// This method uses the system's current locale to apply appropriate percent
    /// symbols, decimal separators, and grouping. The value is interpreted as a
    /// fractional amount, where `1.0` corresponds to `100%`, `0.25` to `25%`, and so on. For a
    /// value already on a 0–100 scale, use ``percent``.
    ///
    /// ## Example
    /// ```swift
    /// let value = 0.123
    /// Text(value.asPercent())  // 12%
    /// Text(value.asPercent(2)) // 12.30%
    /// ```
    ///
    /// - Parameter fractionLength: The exact number of fractional digits to display.
    ///   Defaults to `0`.
    ///
    /// - Returns: A `String` representing the value formatted as a percentage according
    ///   to the current locale with the specified fractional precision.
    func asPercent(_ fractionLength: Int = 0) -> String {
        formatted(.percent.precision(.fractionLength(fractionLength)))
    }
    
    /// The value as an `Int`, rounded to the nearest whole number or truncated toward zero.
    ///
    /// ## Example
    /// ```swift
    /// let value: Double = 3.7
    /// let rounded = value.asInt()        // 4
    /// let truncated = value.asInt(false) // 3
    /// ```
    ///
    /// - Parameter rounded: Whether to round the value before converting it. Pass `false` to
    ///   truncate toward zero. Defaults to `true`.
    ///
    /// - Returns: The value as an integer.
    ///
    /// - Precondition: The value is finite and within `Int`'s range, or the conversion traps.
    func asInt(_ rounded: Bool = true) -> Int {
        Int(rounded ? self.rounded() : self)
    }

    /// Returns the double value formatted as a localized currency string.
    ///
    /// This method formats the receiver using the system's current locale and currency,
    /// falling back to the provided currency identifier when the current locale does not
    /// specify one. The output respects the user's regional settings (such as decimal
    /// separators, grouping, and currency symbol placement).
    ///
    /// Formatting is performed using `Double.formatted(_:)` with a `.currency`
    /// style. The number of fraction digits and symbol presentation are determined by
    /// the current locale and currency.
    ///
    /// ## Example
    /// ```swift
    /// let value = 1234.56
    /// Text(value.currency())      // $1,234.56 (in en_US locale)
    /// Text(value.currency("EUR")) // €1,234.56 (if no currency in locale)
    ///```
    ///
    /// - Parameter identifier: A fallback ISO 4217 currency code (e.g., "USD", "EUR") used
    ///   when `Locale.current.currency` is unavailable. Defaults to "USD".
    ///
    /// - Returns: A `String` representing the value formatted as currency, according to
    ///   the current locale and resolved currency code.
    func currency(_ identifier: String = "USD") -> String {
        guard let code = Locale.current.currency?.identifier else {
            logger(
                .swift,
                message: "Cannot resolve currency code from current locale. Using fallback: \(identifier)",
                type: .default)
            return self.formatted(.currency(code: identifier))
        }
        return self.formatted(.currency(code: code))
    }
    
    /// Converts the value from radians to degrees.
    ///
    /// ## Example
    /// ```swift
    /// Double.pi.degrees // 180
    /// ```
    ///
    /// - SeeAlso: `radians`
    var degrees: Self {
        self * 180 / .pi
    }
    
    /// Indicates whether the double represents a finite, non-NaN number.
    ///
    /// Checks that the value is not NaN, not infinite, and not a signaling NaN.
    ///
    /// Use this to validate inputs before numerical operations that require well-defined,
    /// finite values.
    ///
    /// - Returns: `true` if the value is a valid finite number; otherwise, `false`.
    var isValid: Bool {
        !self.isNaN &&
        !self.isInfinite &&
        !self.isSignalingNaN
    }
    
    /// The number spelled out in words, in the current locale's language, such as "Forty-Two" for `42`.
    var name: String {
        guard let text = NumberFormatter.spellOut.string(from: .init(floatLiteral: self)) else {
            logger(.general, message: "Cannot spell out name for \(self)")
            return self.formatted()
        }
        return text.localizedCapitalized
    }
    
    /// Interprets the value as a whole-number percentage and converts it to its fractional form.
    ///
    /// This property divides the receiver by 100. For example, `25.percentage` yields `0.25`,
    /// which is useful when a percentage expressed as a whole number must be used in
    /// calculations that expect a fractional rate.
    ///
    /// ## Example
    /// ```swift
    /// let value = 25.0
    /// Text(value.percentage)             // 0.25
    /// Text(value.percentage.asPercent()) // 25%
    /// ```
    ///
    /// - Returns: The receiver divided by 100, converting a whole-number percentage
    ///   into a fractional value.
    ///
    /// - Note: This does not format the value as a percent string. For localized percent
    ///   formatting, use `asPercent(_:)`
    ///
    /// - SeeAlso: `asPercent(_:)`
    var percentage: Self {
        self / 100
    }
    
    /// The value, already on a 0–100 scale, formatted as a percentage with up to two fraction digits.
    ///
    /// A whole figure stays whole and a fractional one keeps its digits, so a stored percentage such
    /// as a quarter percent reads as written. The current locale sets the separators and the sign's
    /// position. For a fraction on a 0–1 scale, such as a progress value, use ``asPercent(_:)``.
    ///
    /// ## Example
    ///
    /// ```swift
    /// 30.0.percent    // "30%"
    /// 43.75.percent   // "43.75%"
    /// 0.5.percent     // "0.5%"
    /// ```
    ///
    /// - Returns: The value followed by a percent sign.
    var percent: String {
        percent(.autoupdatingCurrent)
    }

    /// The value formatted as ``percent`` is, in the given locale.
    ///
    /// - Parameter locale: The locale whose separators and sign position the string takes.
    ///
    /// - Returns: The value as a percentage string.
    internal func percent(_ locale: Locale) -> String {
        (self / 100).formatted(.percent.precision(.fractionLength(0...2)).locale(locale))
    }

    /// Converts a fractional value (0.0–1.0) to a `PressureLevel` using predefined thresholds.
    ///
    /// - Returns: A `PressureLevel` corresponding to the receiver's value.
    var pressureLevel: PressureLevel {
        switch self {
        case 0...0.59:           .normal
        case 0.59.nextUp...0.79: .warning
        case 0.79.nextUp...1:    .critical
        default:                 .unknown
        }
    }
    
    /// Converts the value from degrees to radians.
    ///
    /// ## Example
    /// ```swift
    /// 180.0.radians // .pi
    /// ```
    ///
    /// - SeeAlso: `degrees`
    var radians: Self {
        self * .pi / 180
    }
}
