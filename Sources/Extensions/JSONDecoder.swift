//
//  JSONDecoder.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 12/14/26.
//  Apache License 2.0
//

public import Foundation

public extension JSONDecoder {

    /// A decoder that reads `JSONEncoder.iso8601(_:)`'s output back, dates included.
    ///
    /// Use the two together. A file written with ISO 8601 dates and read by a decoder that expects
    /// the default form fails on each date with a `dataCorrupted` error that doesn't name the
    /// mismatch.
    ///
    /// Every read returns its own instance, so a caller can adjust it further without affecting
    /// anyone else.
    ///
    /// ## Example
    /// ```swift
    /// let data = try JSONEncoder.iso8601(false).encode(entries)
    /// let restored = try JSONDecoder.iso8601.decode([Entry].self, from: data)
    /// ```
    static var iso8601: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }
}
