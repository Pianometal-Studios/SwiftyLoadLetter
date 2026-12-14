import Foundation
import Testing
@testable import SwiftyLoadLetter

/// Tests for the ISO 8601 coder pair, which must read back exactly what it writes.
@Suite("JSON coders") struct JSONCoderTests {

    /// A record with a date in it.
    private struct Record: Codable, Equatable {
        let title: String
        let path: String
        let createdAt: Date
    }

    /// A whole number of seconds, so the round trip is exact, since ISO 8601 carries no fraction.
    private let record = Record(
        title: "Sample",
        path: "photos/1/thumb.heic",
        createdAt: Date(timeIntervalSince1970: 1_778_803_200))

    @Test("A record with a date round-trips through the pair")
    func roundTrips() throws {
        let data = try JSONEncoder.iso8601(false).encode(record)
        #expect(try JSONDecoder.iso8601.decode(Record.self, from: data) == record)
    }

    @Test("The date is written as ISO 8601, not as a number")
    func writesIso8601() throws {
        let data = try JSONEncoder.iso8601(false).encode(record)
        let json = try #require(String(data: data, encoding: .utf8))
        #expect(json.contains("2026-05-15T00:00:00Z"))
    }

    @Test("A decoder without the strategy can't read what the encoder wrote")
    func plainDecoderFails() throws {
        let data = try JSONEncoder.iso8601(false).encode(record)
        #expect(throws: (any Error).self) {
            try JSONDecoder().decode(Record.self, from: data)
        }
    }

    @Test("Keys are sorted and slashes are left alone")
    func formatting() throws {
        let data = try JSONEncoder.iso8601(false).encode(record)
        let json = try #require(String(data: data, encoding: .utf8))
        let createdAt = try #require(json.range(of: "\"createdAt\""))
        let path = try #require(json.range(of: "\"path\""))
        let title = try #require(json.range(of: "\"title\""))
        #expect(createdAt.lowerBound < path.lowerBound)
        #expect(path.lowerBound < title.lowerBound)
        #expect(json.contains("photos/1/thumb.heic"))
        #expect(!json.contains("photos\\/1"))
    }

    @Test("Pretty printing is the only thing the flag changes")
    func prettyPrintedFlag() throws {
        let pretty = try JSONEncoder.iso8601().encode(record)
        let minified = try JSONEncoder.iso8601(false).encode(record)
        #expect(pretty.count > minified.count)
        #expect(try JSONDecoder.iso8601.decode(Record.self, from: pretty) == record)
    }

    @Test("Every call hands back its own coder")
    func codersAreIndependent() {
        #expect(JSONDecoder.iso8601 !== JSONDecoder.iso8601)
        #expect(JSONEncoder.iso8601() !== JSONEncoder.iso8601())
    }
}
