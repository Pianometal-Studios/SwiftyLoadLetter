import Testing
@testable import SwiftyLoadLetter

/// Tests for `Listable.collection`, whose keys apps store as database collection and field
/// names, so a change to any key silently strands the data saved under the old one.
@Suite("Listable.collection") struct ListableTests {

    private enum Plain: Listable {
        static let navigationTitle = "Items"
    }

    private enum MultiWord: Listable {
        static let navigationTitle = "User Profiles"
    }

    private enum Hyphenated: Listable {
        static let navigationTitle = "In-App Purchases"
    }

    private enum Punctuated: Listable {
        static let navigationTitle = "Task List!"
    }

    private enum MixedWhitespace: Listable {
        static let navigationTitle = "Key\tItems\n"
    }

    @Test("A title becomes a lowercase key with whitespace and punctuation removed", arguments: zip(
        [Plain.collection, MultiWord.collection, Hyphenated.collection, Punctuated.collection, MixedWhitespace.collection],
        ["items", "userprofiles", "inapppurchases", "tasklist", "keyitems"]))
    func collectionKey(_ key: String, expected: String) {
        #expect(key == expected)
    }
}
