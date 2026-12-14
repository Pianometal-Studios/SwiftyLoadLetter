//
//  JSONEncoder.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 12/14/26.
//  Apache License 2.0
//

public import Foundation

public extension JSONEncoder {

    /// An encoder that writes dates as ISO 8601 text, with sorted keys and unescaped forward slashes.
    ///
    /// A file a person may read, another system may parse and a later version must still decode
    /// shouldn't store a date as a count of seconds since 2001. ISO 8601 is readable, sorts as text
    /// in the order it sorts in time, and is what most systems exchange dates in. Sorted keys make
    /// two encodings of equal values match byte for byte, and unescaped slashes keep text such as
    /// `3.3 V / 100 kHz` as written.
    ///
    /// Pair it with `JSONDecoder.iso8601`, which reads its output back.
    ///
    /// ## Example
    /// ```swift
    /// // As small as it goes.
    /// let data = try JSONEncoder.iso8601(false).encode(entries)
    ///
    /// // Meant to be read.
    /// let report = try JSONEncoder.iso8601().encode(summary)
    /// ```
    ///
    /// - Parameter prettyPrinted: Whether to indent and line-break the output. Defaults to `true`.
    ///
    /// - Returns: A newly configured encoder. Every call returns its own instance, so a caller can
    ///   adjust it further without affecting anyone else.
    static func iso8601(_ prettyPrinted: Bool = true) -> JSONEncoder {
        let encoder = JSONEncoder()
        encoder.outputFormatting = prettyPrinted
            ? [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
            : [.sortedKeys, .withoutEscapingSlashes]
        encoder.dateEncodingStrategy = .iso8601
        return encoder
    }
}
